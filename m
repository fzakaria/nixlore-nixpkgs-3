From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] live555: 2018.02.28 -> 2018.10.17
Date: Sun, 18 Nov 2018 19:10:55 +0000
Message-ID: <50613.c439717358@nixpkgs.nixlore.dev>
In-Reply-To: <50613@nixpkgs.nixlore.dev>
References: <50613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50613#issuecomment-439717358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50613&attempt_id=b1a5bd3e-6643-4754-94df-7bd8ffc15a9c)

Attempted: vlc

Partial log (click to expand)
```
/nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4/share/vlc/utils/gnome-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4/share/vlc/utils/video-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4...
postPatchMkspecs
/nix/store/n6yysyij2jf0757355qhmr2c8yhj47hi-vlc-3.0.4
```
