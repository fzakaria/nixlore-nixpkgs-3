From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pdf2svg: add autoreconf hook
Date: Tue, 22 Dec 2015 23:31:32 +0000
Message-ID: <11888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11888
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes builds that may fail due to all files in the archive having the same timestamp. As shown in the [i686 build](https://hydra.nixos.org/build/29214063/nixlog/1/raw) that @vcunat brought to my attention. Forcing a regeneration of the autotool files resolves the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11888
base-commit: cd7cfcc9a22fe61d7ff08befece3894225f8d064
