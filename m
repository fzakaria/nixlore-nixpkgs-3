From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kore: fix build with gcc7
Date: Sat, 10 Mar 2018 18:15:08 +0000
Message-ID: <36763.c372051545@nixpkgs.nixlore.dev>
In-Reply-To: <36763@nixpkgs.nixlore.dev>
References: <36763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36763#issuecomment-372051545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36763&attempt_id=5a1ad715-b5c5-44f2-a6e2-5cf8d3e43e4b)

Partial log (click to expand)
```
install -m 555 kore /nix/store/5l7hsnwvygxl7dsnyas7r13ldj6hn32x-kore-2.0.0/bin/kore
install -m 644 includes/*.h /nix/store/5l7hsnwvygxl7dsnyas7r13ldj6hn32x-kore-2.0.0/include/kore
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5l7hsnwvygxl7dsnyas7r13ldj6hn32x-kore-2.0.0
shrinking /nix/store/5l7hsnwvygxl7dsnyas7r13ldj6hn32x-kore-2.0.0/bin/kore
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5l7hsnwvygxl7dsnyas7r13ldj6hn32x-kore-2.0.0/bin 
patching script interpreter paths in /nix/store/5l7hsnwvygxl7dsnyas7r13ldj6hn32x-kore-2.0.0
checking for references to /tmp/nix-build-kore-2.0.0.drv-0 in /nix/store/5l7hsnwvygxl7dsnyas7r13ldj6hn32x-kore-2.0.0...
/nix/store/5l7hsnwvygxl7dsnyas7r13ldj6hn32x-kore-2.0.0
```
