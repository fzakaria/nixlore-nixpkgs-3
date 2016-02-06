From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libva: populate bin output
Date: Sat, 06 Feb 2016 13:56:26 +0000
Message-ID: <12845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12845
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full build was not populating the bin output correctly because of
the use of `make DESTDIR=$(out)`.

/cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12845
base-commit: c8577b9f30ec99bc430694a1a377cf91bbcdba98
