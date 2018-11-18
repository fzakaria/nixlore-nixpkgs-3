From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] live555: 2018.02.28 -> 2018.10.17
Date: Sun, 18 Nov 2018 18:30:06 +0000
Message-ID: <50613.c439714418@nixpkgs.nixlore.dev>
In-Reply-To: <50613@nixpkgs.nixlore.dev>
References: <50613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50613#issuecomment-439714418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50613&attempt_id=c34d1cd9-770c-44e3-8165-fbf40b0d3fb8)

Attempted: vlc

Partial log (click to expand)
```
/nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4/share/vlc/utils/video-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4/share/vlc/utils/gnome-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4...
postPatchMkspecs
/nix/store/6pn8b4vq9s3hym7xzc91v737xrr81xhc-vlc-3.0.4
```
