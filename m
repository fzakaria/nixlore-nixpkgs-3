From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 22:57:36 +0000
Message-ID: <45055.c413365290@nixpkgs.nixlore.dev>
In-Reply-To: <45055@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#issuecomment-413365290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45055&attempt_id=5051d5a2-6930-43f5-b975-fdad69c2e2e5)

Attempted: slack-cli

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bsb84b0i65n004y1xgmark7bg5cmsv0c-slack-cli-0.18.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bsb84b0i65n004y1xgmark7bg5cmsv0c-slack-cli-0.18.0/bin
patching script interpreter paths in /nix/store/bsb84b0i65n004y1xgmark7bg5cmsv0c-slack-cli-0.18.0
/nix/store/bsb84b0i65n004y1xgmark7bg5cmsv0c-slack-cli-0.18.0/bin/.slack-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bsb84b0i65n004y1xgmark7bg5cmsv0c-slack-cli-0.18.0...
/nix/store/bsb84b0i65n004y1xgmark7bg5cmsv0c-slack-cli-0.18.0
```
