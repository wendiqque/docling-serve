# Same image tested locally (reported Docling Serve 1.37.0), pinned by digest
FROM quay.io/docling-project/docling-serve-cpu@sha256:8376600bcc1ba41d06b26f4af10fe1ba0071578e85d0857447f4c2fdda9308a8

ENV DOCLING_SERVE_ENABLE_UI=1
EXPOSE 5001
