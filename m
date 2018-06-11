From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.4 -> 0.5.5
Date: Mon, 11 Jun 2018 01:52:10 +0000
Message-ID: <41785.c396101710@nixpkgs.nixlore.dev>
In-Reply-To: <41785@nixpkgs.nixlore.dev>
References: <41785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41785#issuecomment-396101710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41785&attempt_id=91434b8c-6ba5-473a-9b33-5b5363e94f42)

Attempted: sequeler

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/w73sak9b5l2pds7gjz0i2h1v7cavqpwp-sequeler-0.5.5/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/w73sak9b5l2pds7gjz0i2h1v7cavqpwp-sequeler-0.5.5
shrinking /nix/store/w73sak9b5l2pds7gjz0i2h1v7cavqpwp-sequeler-0.5.5/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w73sak9b5l2pds7gjz0i2h1v7cavqpwp-sequeler-0.5.5/bin
patching script interpreter paths in /nix/store/w73sak9b5l2pds7gjz0i2h1v7cavqpwp-sequeler-0.5.5
checking for references to /build in /nix/store/w73sak9b5l2pds7gjz0i2h1v7cavqpwp-sequeler-0.5.5...
```
