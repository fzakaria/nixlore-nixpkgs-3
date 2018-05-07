From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Mon, 07 May 2018 11:12:44 +0000
Message-ID: <35482.c387033405@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387033405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=be9175c8-01a6-40d9-aaa8-cbdd2d245db2)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pwi2xgqky5c91iby4fdmbaspm2xdvz4z-rrootage-0.23a
shrinking /nix/store/pwi2xgqky5c91iby4fdmbaspm2xdvz4z-rrootage-0.23a/bin/rrootage
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwi2xgqky5c91iby4fdmbaspm2xdvz4z-rrootage-0.23a/bin
patching script interpreter paths in /nix/store/pwi2xgqky5c91iby4fdmbaspm2xdvz4z-rrootage-0.23a
checking for references to /build in /nix/store/pwi2xgqky5c91iby4fdmbaspm2xdvz4z-rrootage-0.23a...
/nix/store/5vz2a0xkryqp2qy2xh0c93a82zzcdap8-bulletml-0.0.6
/nix/store/pwi2xgqky5c91iby4fdmbaspm2xdvz4z-rrootage-0.23a
```
