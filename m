From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: add support for hidpi mode
Date: Wed, 16 May 2018 08:33:13 +0000
Message-ID: <40579.c389439801@nixpkgs.nixlore.dev>
In-Reply-To: <40579@nixpkgs.nixlore.dev>
References: <40579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40579#issuecomment-389439801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40579&attempt_id=1a65c699-5d71-4aa1-9352-a5fa2f1a541e)

Attempted: sddm

Partial log (click to expand)
```
shrinking /nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0/bin/sddm
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0/lib  /nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0/libexec  /nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0/bin
patching script interpreter paths in /nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0
/nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0/share/sddm/scripts/wayland-session: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0/share/sddm/scripts/Xsession: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/f1gz6l5mw6716gjgwfc8pi5nimir3lgq-sddm-0.17.0
```
