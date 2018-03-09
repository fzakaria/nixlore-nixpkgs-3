From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengrok: 0.12.5 -> 1.0
Date: Fri, 09 Mar 2018 13:02:09 +0000
Message-ID: <36639.c371806335@nixpkgs.nixlore.dev>
In-Reply-To: <36639@nixpkgs.nixlore.dev>
References: <36639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36639#issuecomment-371806335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36639&attempt_id=65a9a28a-d4fc-4b92-aa70-97fb911e34e0)

Partial log (click to expand)
```
installing
post-installation fixup
moving /nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0/man to /nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0/share/man
moving /nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0/doc to /nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0/share/doc
gzipping man pages under /nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0/lib  /nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0/bin
patching script interpreter paths in /nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0
/nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0/bin/.OpenGrok-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/yh1ia1qymcpza8210yac9f92mmdawdf3-opengrok-1.0
```
