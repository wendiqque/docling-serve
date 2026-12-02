# Pinned to a release tag, not a bare digest: quay.io deletes digests once no tag points at them
# (the old 1.37.0 digest pin stopped resolving and broke the Railway build). v1.38.0 matches the
# source checked out in this repo, so docling_serve/settings.py documents these variables.
FROM quay.io/docling-project/docling-serve-cpu:v1.38.0

# Memory: this service was the largest RAM user on Railway (~1.8 GB on average).
# - One local worker instead of two: each worker can hold a whole document's page images during a
#   conversion. woobee_server sends one job at a time (INDEX_CONCURRENCY = 1 in documentSearch.js).
# - Refuse documents over 300 pages, the same limit woobee_server applies (MAX_INDEX_PAGES), so one
#   huge PDF can't push memory to a peak that Python then keeps reserved.
# - No Gradio UI in production.
# Models still load at boot: uploads are converted while the user waits (resolvers/document.js),
# so the first request after a restart must not pay for loading them.
ENV DOCLING_SERVE_ENABLE_UI=0 \
    DOCLING_SERVE_ENG_LOC_NUM_WORKERS=1 \
    DOCLING_SERVE_MAX_NUM_PAGES=300

EXPOSE 5001
