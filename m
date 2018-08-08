From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.37 -> 0.38
Date: Wed, 08 Aug 2018 08:57:02 +0000
Message-ID: <44688.c411336481@nixpkgs.nixlore.dev>
In-Reply-To: <44688@nixpkgs.nixlore.dev>
References: <44688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44688#issuecomment-411336481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44688&attempt_id=7035bab7-fe85-43eb-8127-47ff06f4bf5f)

Attempted: spectre-meltdown-checker

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d2g1m2q4ikq7cwws0k06rvbyyw7d357y-spectre-meltdown-checker-0.38
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2g1m2q4ikq7cwws0k06rvbyyw7d357y-spectre-meltdown-checker-0.38/bin
patching script interpreter paths in /nix/store/d2g1m2q4ikq7cwws0k06rvbyyw7d357y-spectre-meltdown-checker-0.38
/nix/store/d2g1m2q4ikq7cwws0k06rvbyyw7d357y-spectre-meltdown-checker-0.38/bin/.spectre-meltdown-checker-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/d2g1m2q4ikq7cwws0k06rvbyyw7d357y-spectre-meltdown-checker-0.38...
/nix/store/d2g1m2q4ikq7cwws0k06rvbyyw7d357y-spectre-meltdown-checker-0.38
```
