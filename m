From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmanage: fix build
Date: Thu, 01 Mar 2018 14:13:56 +0000
Message-ID: <36164.c369604011@nixpkgs.nixlore.dev>
In-Reply-To: <36164@nixpkgs.nixlore.dev>
References: <36164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36164#issuecomment-369604011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36164&attempt_id=0c8f7d11-3e73-4717-935c-3f86cbbef992)

Partial log (click to expand)
```
Installation Successful
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2
shrinking /nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2/sbin/pgmanage
gzipping man pages under /nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2/share/man/
stripping (with flags -S) in /nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2/sbin 
patching script interpreter paths in /nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2
checking for references to /tmp/nix-build-pgmanage-10.0.2.drv-0 in /nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2...
moving /nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2/sbin/* to /nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2/bin
/nix/store/badk522ww4jagql7gr1hh0h4ppqp8y4b-pgmanage-10.0.2
```
