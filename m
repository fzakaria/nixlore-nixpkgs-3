From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.5 -> 18.6
Date: Thu, 16 Aug 2018 18:52:50 +0000
Message-ID: <45129.c413648653@nixpkgs.nixlore.dev>
In-Reply-To: <45129@nixpkgs.nixlore.dev>
References: <45129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45129#issuecomment-413648653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45129&attempt_id=4fe72885-6e42-41f8-bd1b-af8feee7414d)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ynrd5lxrn3bbgr7swwxniwbfpdvvfhgw-snd-18.6
shrinking /nix/store/ynrd5lxrn3bbgr7swwxniwbfpdvvfhgw-snd-18.6/bin/snd
gzipping man pages under /nix/store/ynrd5lxrn3bbgr7swwxniwbfpdvvfhgw-snd-18.6/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ynrd5lxrn3bbgr7swwxniwbfpdvvfhgw-snd-18.6/bin
patching script interpreter paths in /nix/store/ynrd5lxrn3bbgr7swwxniwbfpdvvfhgw-snd-18.6
checking for references to /build in /nix/store/ynrd5lxrn3bbgr7swwxniwbfpdvvfhgw-snd-18.6...
/nix/store/ynrd5lxrn3bbgr7swwxniwbfpdvvfhgw-snd-18.6
```
