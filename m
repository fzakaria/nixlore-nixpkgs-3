From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcurl wrong config flags when cross compiling
Date: Fri, 29 Jun 2018 15:55:49 +0000
Message-ID: <42778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42778
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be `--with-random=/dev/urandom`.

https://github.com/NixOS/nixpkgs/blob/8e78a9a68fea58147541444e9cd57d7043be3ee7/pkgs/tools/networking/curl/default.nix#L99

A similar issue happens for `curl` 7.59.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42778
