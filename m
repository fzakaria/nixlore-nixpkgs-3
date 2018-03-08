From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secret: 0.2.2 -> 0.2.3
Date: Thu, 08 Mar 2018 17:34:05 +0000
Message-ID: <36541.c371562397@nixpkgs.nixlore.dev>
In-Reply-To: <36541@nixpkgs.nixlore.dev>
References: <36541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36541#issuecomment-371562397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36541&attempt_id=6c6b4eec-64bc-47f8-a92d-93d6b417faec)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5f9ki7kbirk84j77hfvs09dqlqdli79b-git-secret-0.2.3
gzipping man pages under /nix/store/5f9ki7kbirk84j77hfvs09dqlqdli79b-git-secret-0.2.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5f9ki7kbirk84j77hfvs09dqlqdli79b-git-secret-0.2.3/bin 
patching script interpreter paths in /nix/store/5f9ki7kbirk84j77hfvs09dqlqdli79b-git-secret-0.2.3
/nix/store/5f9ki7kbirk84j77hfvs09dqlqdli79b-git-secret-0.2.3/bin/.git-secret-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-git-secret-0.2.3.drv-0 in /nix/store/5f9ki7kbirk84j77hfvs09dqlqdli79b-git-secret-0.2.3...
/nix/store/5f9ki7kbirk84j77hfvs09dqlqdli79b-git-secret-0.2.3
```
