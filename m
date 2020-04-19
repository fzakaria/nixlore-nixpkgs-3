From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildGoPackage: use $out instead of $bin
Date: Sun, 19 Apr 2020 06:29:04 +0000
Message-ID: <85535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85535
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @kalbasit @Mic92

This changes `buildGoPackage` to use to `$out` instead of `$bin` which matches the behaviour of `buildGoModule` (and `buildRustPackage`).

https://github.com/NixOS/nixpkgs/blob/a2d9f5843336b00398542448321a497309907d05/pkgs/servers/sql/cockroachdb/default.nix#L53-L57

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85535
base-commit: 4dc492db17ea0ac75dd9617053e7ce563a8b16b9
