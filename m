From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Wed, 28 Feb 2018 17:59:21 +0000
Message-ID: <36133.c369326499@nixpkgs.nixlore.dev>
In-Reply-To: <36133@nixpkgs.nixlore.dev>
References: <36133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36133#issuecomment-369326499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36133&attempt_id=aac8aa1d-b074-4cb1-80db-44688c23ab52)

Partial log (click to expand)
```
shrinking /nix/store/qn9z5y9j9q6qi7czpckrjv2r5sdhb36l-keepassxc-2.3.0/bin/keepassxc-cli
shrinking /nix/store/qn9z5y9j9q6qi7czpckrjv2r5sdhb36l-keepassxc-2.3.0/bin/keepassxc
shrinking /nix/store/qn9z5y9j9q6qi7czpckrjv2r5sdhb36l-keepassxc-2.3.0/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/qn9z5y9j9q6qi7czpckrjv2r5sdhb36l-keepassxc-2.3.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qn9z5y9j9q6qi7czpckrjv2r5sdhb36l-keepassxc-2.3.0/lib  /nix/store/qn9z5y9j9q6qi7czpckrjv2r5sdhb36l-keepassxc-2.3.0/bin 
patching script interpreter paths in /nix/store/qn9z5y9j9q6qi7czpckrjv2r5sdhb36l-keepassxc-2.3.0
checking for references to /tmp/nix-build-keepassxc-2.3.0.drv-0 in /nix/store/qn9z5y9j9q6qi7czpckrjv2r5sdhb36l-keepassxc-2.3.0...
postPatchMkspecs
postPatchMkspecs
```
