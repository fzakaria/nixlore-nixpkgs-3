From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] conda: Add LIBARCHIVE
Date: Tue, 18 Jun 2019 08:22:43 +0000
Message-ID: <63421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63421
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`conda-build` needs to be able to find libarchive to extract packages;
it tries to `dlopen` the library given by `LIBARCHIVE`.

Tested by packaging a few things in `conda-shell`.

cc @jluttine @bhipple

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63421
base-commit: 1ef7e40a9ce09c35103b4846a78b5dbb190e59c4
