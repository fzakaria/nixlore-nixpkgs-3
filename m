From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crispyDoom: 5.2 -> 5.3
Date: Fri, 17 Aug 2018 12:03:17 +0000
Message-ID: <45248.c413844002@nixpkgs.nixlore.dev>
In-Reply-To: <45248@nixpkgs.nixlore.dev>
References: <45248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45248#issuecomment-413844002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45248&attempt_id=820ca797-fb53-4d78-a098-56b61d7e9bfa)

Attempted: crispyDoom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kvj3y5hkabiapc44x09yby4f17kwir42-crispy-doom-5.3
shrinking /nix/store/kvj3y5hkabiapc44x09yby4f17kwir42-crispy-doom-5.3/bin/crispy-doom-setup
shrinking /nix/store/kvj3y5hkabiapc44x09yby4f17kwir42-crispy-doom-5.3/bin/crispy-server
shrinking /nix/store/kvj3y5hkabiapc44x09yby4f17kwir42-crispy-doom-5.3/bin/crispy-doom
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvj3y5hkabiapc44x09yby4f17kwir42-crispy-doom-5.3/bin
patching script interpreter paths in /nix/store/kvj3y5hkabiapc44x09yby4f17kwir42-crispy-doom-5.3
checking for references to /build in /nix/store/kvj3y5hkabiapc44x09yby4f17kwir42-crispy-doom-5.3...
/nix/store/kvj3y5hkabiapc44x09yby4f17kwir42-crispy-doom-5.3
```
