From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmanage: fix build
Date: Thu, 01 Mar 2018 14:24:05 +0000
Message-ID: <36164.c369606938@nixpkgs.nixlore.dev>
In-Reply-To: <36164@nixpkgs.nixlore.dev>
References: <36164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36164#issuecomment-369606938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36164&attempt_id=f7a49a3e-45e8-4b8f-81b0-56135c2b6f4d)

Partial log (click to expand)
```
Installation Successful
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2
shrinking /nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2/sbin/pgmanage
gzipping man pages under /nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2/share/man/
stripping (with flags -S) in /nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2/sbin
patching script interpreter paths in /nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2
checking for references to /build in /nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2...
moving /nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2/sbin/* to /nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2/bin
/nix/store/lr706ndfnifdfh65kmhlrf2v2afgrggc-pgmanage-10.0.2
```
