From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Tue, 12 May 2015 15:13:01 +0000
Message-ID: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -u` leads to the above error.

log here: [gist: $nix-env -u](https://gist.github.com/nomosyn/b0dfc0368dfaf17d62f4)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7825
