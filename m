From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Wed, 05 Sep 2018 00:45:44 +0000
Message-ID: <45708.c418562533@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-418562533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=660fb20f-f033-4e6f-8b8b-f6671f9b44d8)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8qlni68w7h952afzj1xq6jml9qwvi5y8-boehm-gc-7.6.8-dev
patching script interpreter paths in /nix/store/8qlni68w7h952afzj1xq6jml9qwvi5y8-boehm-gc-7.6.8-dev
checking for references to /build in /nix/store/8qlni68w7h952afzj1xq6jml9qwvi5y8-boehm-gc-7.6.8-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gsl3jf8s10abjkm30h4zwj5wnaljngyv-boehm-gc-7.6.8-doc
patching script interpreter paths in /nix/store/gsl3jf8s10abjkm30h4zwj5wnaljngyv-boehm-gc-7.6.8-doc
checking for references to /build in /nix/store/gsl3jf8s10abjkm30h4zwj5wnaljngyv-boehm-gc-7.6.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/p4sbx0a444550rkhcikx8mbf46fynl5b-boehm-gc-7.6.8-debug
patching script interpreter paths in /nix/store/p4sbx0a444550rkhcikx8mbf46fynl5b-boehm-gc-7.6.8-debug
checking for references to /build in /nix/store/p4sbx0a444550rkhcikx8mbf46fynl5b-boehm-gc-7.6.8-debug...
/nix/store/prs0xz5vjh0r75a0ycxg9mlw6g3ibhkr-boehm-gc-7.6.8
```
