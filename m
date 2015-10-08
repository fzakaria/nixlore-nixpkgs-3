From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recoll uses wrong pdftotext package
Date: Thu, 08 Oct 2015 10:26:35 +0000
Message-ID: <10284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10284
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recoll package should use`pdftotext` from `poppler_utils` for indexing pdf files, rather than `xpdf`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10284
