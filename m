From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes the lldpd service not starting on NixOS 18.09
Date: Tue, 11 Sep 2018 18:43:05 +0000
Message-ID: <46367.c420378685@nixpkgs.nixlore.dev>
In-Reply-To: <46367@nixpkgs.nixlore.dev>
References: <46367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46367#issuecomment-420378685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46367&attempt_id=7a1394f5-6360-4244-9a0d-7cf0407649ad)

Attempted: lldpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7c7lkj1al739vhmwac53rch8rynckm8b-lldpd-1.0.1-man
gzipping man pages under /nix/store/7c7lkj1al739vhmwac53rch8rynckm8b-lldpd-1.0.1-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7c7lkj1al739vhmwac53rch8rynckm8b-lldpd-1.0.1-man
checking for references to /build in /nix/store/7c7lkj1al739vhmwac53rch8rynckm8b-lldpd-1.0.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/ivfnv8v3hx6mv67j1h2qg2hr26knkf25-lldpd-1.0.1-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ivfnv8v3hx6mv67j1h2qg2hr26knkf25-lldpd-1.0.1-doc
checking for references to /build in /nix/store/ivfnv8v3hx6mv67j1h2qg2hr26knkf25-lldpd-1.0.1-doc...
/nix/store/fjxvsz4jalhmgn0xkf6qksazs0bn64g8-lldpd-1.0.1
```
