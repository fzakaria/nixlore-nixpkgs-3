From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 0.9.2 -> 0.9.3
Date: Sun, 18 Nov 2018 11:21:45 +0000
Message-ID: <50575.c439685262@nixpkgs.nixlore.dev>
In-Reply-To: <50575@nixpkgs.nixlore.dev>
References: <50575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50575#issuecomment-439685262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50575&attempt_id=8cade27d-fc6f-4b5f-bc1d-7c82a46d56ab)

Attempted: samplv1

Partial log (click to expand)
```
shrinking /nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3/lib/libsamplv1_ui.so.0.9.3
shrinking /nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3/lib/libsamplv1.so.0.9.3
shrinking /nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3/bin/samplv1_jack
gzipping man pages under /nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3/lib  /nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3/bin
patching script interpreter paths in /nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3
checking for references to /build in /nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3...
postPatchMkspecs
/nix/store/qv58zhy7wnvlzivhsnargr7rqnq0wa88-samplv1-0.9.3
```
