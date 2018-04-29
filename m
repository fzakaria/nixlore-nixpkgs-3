From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: fix build
Date: Sun, 29 Apr 2018 20:41:56 +0000
Message-ID: <39684.c385280027@nixpkgs.nixlore.dev>
In-Reply-To: <39684@nixpkgs.nixlore.dev>
References: <39684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39684#issuecomment-385280027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39684&attempt_id=a184cb40-3dea-413a-9076-f98b559f4fd7)

Attempted: notary

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6d5k010byb7417v58y441aqwqmc7l2gk-notary-0.6.1-bin
shrinking /nix/store/6d5k010byb7417v58y441aqwqmc7l2gk-notary-0.6.1-bin/bin/notary
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6d5k010byb7417v58y441aqwqmc7l2gk-notary-0.6.1-bin/bin
patching script interpreter paths in /nix/store/6d5k010byb7417v58y441aqwqmc7l2gk-notary-0.6.1-bin
checking for references to /build in /nix/store/6d5k010byb7417v58y441aqwqmc7l2gk-notary-0.6.1-bin...
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/6d5k010byb7417v58y441aqwqmc7l2gk-notary-0.6.1-bin
```
