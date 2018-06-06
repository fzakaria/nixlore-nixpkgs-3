From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-tools: 2.10.3 -> 2.10.4
Date: Wed, 06 Jun 2018 07:41:42 +0000
Message-ID: <41539.c394972593@nixpkgs.nixlore.dev>
In-Reply-To: <41539@nixpkgs.nixlore.dev>
References: <41539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41539#issuecomment-394972593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41539&attempt_id=f51c2046-f38e-4693-aec4-02c5334c7db9)

Attempted: lttng-tools

Partial log (click to expand)
```
shrinking /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4/bin/lttng-relayd
shrinking /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4/bin/lttng-crash
shrinking /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4/bin/lttng
shrinking /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4/lib/lttng/libexec/lttng-consumerd
shrinking /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4/lib/liblttng-ctl.so.0.0.0
gzipping man pages under /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4/lib  /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4/bin
patching script interpreter paths in /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4
checking for references to /build in /nix/store/0qhhv287185cnjbf6rbdz0hsmxsc4l5s-lttng-tools-2.10.4...
```
