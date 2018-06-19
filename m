From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-polkit: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 13:40:39 +0000
Message-ID: <42235.c398402543@nixpkgs.nixlore.dev>
In-Reply-To: <42235@nixpkgs.nixlore.dev>
References: <42235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42235#issuecomment-398402543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42235&attempt_id=79b3d480-f33a-4f8b-8200-7f4142a4f63f)

Attempted: mate.mate-polkit

Partial log (click to expand)
```
make[1]: Leaving directory '/build/mate-polkit-1.20.1'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awc4q5hsxwj22w2lghkymbg9r879diiv-mate-polkit-1.20.1
shrinking /nix/store/awc4q5hsxwj22w2lghkymbg9r879diiv-mate-polkit-1.20.1/libexec/polkit-mate-authentication-agent-1
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awc4q5hsxwj22w2lghkymbg9r879diiv-mate-polkit-1.20.1/libexec
patching script interpreter paths in /nix/store/awc4q5hsxwj22w2lghkymbg9r879diiv-mate-polkit-1.20.1
checking for references to /build in /nix/store/awc4q5hsxwj22w2lghkymbg9r879diiv-mate-polkit-1.20.1...
/nix/store/awc4q5hsxwj22w2lghkymbg9r879diiv-mate-polkit-1.20.1
```
