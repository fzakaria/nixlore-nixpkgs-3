From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkperf: init at 0.40.0
Date: Thu, 12 Jul 2018 22:51:36 +0000
Message-ID: <43443.c404674867@nixpkgs.nixlore.dev>
In-Reply-To: <43443@nixpkgs.nixlore.dev>
References: <43443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43443#issuecomment-404674867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43443&attempt_id=0cdeeacd-ef8f-4608-b9ab-c7009ef12c36)

Attempted: gtkperf

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
moving /nix/store/q873jvvzdsgqv10wim6wrzaa6d07ca8n-gtkperf-0.40.0/doc to /nix/store/q873jvvzdsgqv10wim6wrzaa6d07ca8n-gtkperf-0.40.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/q873jvvzdsgqv10wim6wrzaa6d07ca8n-gtkperf-0.40.0
shrinking /nix/store/q873jvvzdsgqv10wim6wrzaa6d07ca8n-gtkperf-0.40.0/bin/gtkperf
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q873jvvzdsgqv10wim6wrzaa6d07ca8n-gtkperf-0.40.0/bin
patching script interpreter paths in /nix/store/q873jvvzdsgqv10wim6wrzaa6d07ca8n-gtkperf-0.40.0
checking for references to /build in /nix/store/q873jvvzdsgqv10wim6wrzaa6d07ca8n-gtkperf-0.40.0...
/nix/store/q873jvvzdsgqv10wim6wrzaa6d07ca8n-gtkperf-0.40.0
```
