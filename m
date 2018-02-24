From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks: point to udisks2
Date: Sat, 24 Feb 2018 22:27:45 +0000
Message-ID: <35492.c368265307@nixpkgs.nixlore.dev>
In-Reply-To: <35492@nixpkgs.nixlore.dev>
References: <35492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35492#issuecomment-368265307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35492&attempt_id=059e4c62-380c-434f-adcd-bcb8f3f351b4)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rdr27ybzf0c521f72k3s58la6sfbf71g-spacefm-1.0.5/bin
patching script interpreter paths in /nix/store/rdr27ybzf0c521f72k3s58la6sfbf71g-spacefm-1.0.5
/nix/store/rdr27ybzf0c521f72k3s58la6sfbf71g-spacefm-1.0.5/bin/spacefm-installer: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/rdr27ybzf0c521f72k3s58la6sfbf71g-spacefm-1.0.5...
Wrapping program /nix/store/rdr27ybzf0c521f72k3s58la6sfbf71g-spacefm-1.0.5/bin/spacefm-installer
Wrapping program /nix/store/rdr27ybzf0c521f72k3s58la6sfbf71g-spacefm-1.0.5/bin/spacefm
Wrapping program /nix/store/rdr27ybzf0c521f72k3s58la6sfbf71g-spacefm-1.0.5/bin/spacefm-auth
/nix/store/rdr27ybzf0c521f72k3s58la6sfbf71g-spacefm-1.0.5
/nix/store/17iam1i41fjxrjyhgqp6jgwss0kmbv0z-udisks-2.1.6
/nix/store/9qmbdp4c57fjdn7clbqs8cypr2jfzw5i-udisks-glue-1.3.5
```
