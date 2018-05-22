From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune-unstable: 2018-03-22 -> 2018-05-21, debug mode disabled
Date: Tue, 22 May 2018 00:27:53 +0000
Message-ID: <40889.c390825311@nixpkgs.nixlore.dev>
In-Reply-To: <40889@nixpkgs.nixlore.dev>
References: <40889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40889#issuecomment-390825311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40889&attempt_id=ec828d8b-7e01-4281-9989-9c72655238b7)

Attempted: kakoune

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/45pdbqx7bllxpnv0sgx9s14chxf27392-kakoune-unstable-2018-05-21/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/45pdbqx7bllxpnv0sgx9s14chxf27392-kakoune-unstable-2018-05-21
shrinking /nix/store/45pdbqx7bllxpnv0sgx9s14chxf27392-kakoune-unstable-2018-05-21/bin/kak
gzipping man pages under /nix/store/45pdbqx7bllxpnv0sgx9s14chxf27392-kakoune-unstable-2018-05-21/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/45pdbqx7bllxpnv0sgx9s14chxf27392-kakoune-unstable-2018-05-21/bin
patching script interpreter paths in /nix/store/45pdbqx7bllxpnv0sgx9s14chxf27392-kakoune-unstable-2018-05-21
checking for references to /build in /nix/store/45pdbqx7bllxpnv0sgx9s14chxf27392-kakoune-unstable-2018-05-21...
/nix/store/45pdbqx7bllxpnv0sgx9s14chxf27392-kakoune-unstable-2018-05-21
```
