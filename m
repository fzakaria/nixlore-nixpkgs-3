From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: 0.10.7 -> 0.11.1
Date: Thu, 24 May 2018 15:53:16 +0000
Message-ID: <41027.c391766020@nixpkgs.nixlore.dev>
In-Reply-To: <41027@nixpkgs.nixlore.dev>
References: <41027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41027#issuecomment-391766020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41027&attempt_id=93415c7b-1f8e-481a-9af2-c5435ccfaf4f)

Attempted: qtile

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1
/nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1/bin/dqcmd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1/bin/iqshell: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1...
wrapping `/nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1/bin/.qtile-wrapped'...
wrapping `/nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1/bin/qcmd'...
wrapping `/nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1/bin/qtile-run'...
wrapping `/nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1/bin/qshell'...
wrapping `/nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1/bin/qtile-top'...
/nix/store/zcr3yl0xjasr8dqr2gzw5l72q9nfnlpq-qtile-0.11.1
```
