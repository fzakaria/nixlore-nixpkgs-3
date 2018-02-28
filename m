From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pptp: 1.9.0 -> 1.10.0
Date: Wed, 28 Feb 2018 12:43:46 +0000
Message-ID: <35974.c369228139@nixpkgs.nixlore.dev>
In-Reply-To: <35974@nixpkgs.nixlore.dev>
References: <35974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35974#issuecomment-369228139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35974&attempt_id=4801032f-6c90-46fd-bdf1-2183c1497dc2)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0
shrinking /nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0/sbin/pptp
gzipping man pages under /nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0/sbin
patching script interpreter paths in /nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0
/nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0/sbin/pptpsetup: interpreter directive changed from "/usr/bin/perl" to "/nix/store/8040kzydc5dwzlnxj9cv0zqdqw9pw6ci-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0...
moving /nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0/sbin/* to /nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0/bin
/nix/store/ql7cm61fmp8hf2mrqwa39mrld7pdalna-pptp-1.10.0
```
