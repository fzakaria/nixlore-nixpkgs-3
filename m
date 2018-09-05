From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-smalltalk: fix build
Date: Wed, 05 Sep 2018 21:22:30 +0000
Message-ID: <46122.c418885893@nixpkgs.nixlore.dev>
In-Reply-To: <46122@nixpkgs.nixlore.dev>
References: <46122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46122#issuecomment-418885893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46122&attempt_id=b1b0ac52-ec4e-47d3-96d3-eda251148ec5)

Attempted: gnu-smalltalk

Partial log (click to expand)
```
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/uzoo: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/uzip: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/patchfs: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/lslR: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/utar: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/bin/gst-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/share/smalltalk/examples/xml.sed: interpreter directive changed from " /bin/sed -f" to "/nix/store/ny5p32137wfyzdm485xfdck21w1gyl3g-gnused-4.5/bin/sed -f"
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/share/smalltalk/examples/pepe.sed: interpreter directive changed from " /bin/sed -nf" to "/nix/store/ny5p32137wfyzdm485xfdck21w1gyl3g-gnused-4.5/bin/sed -nf"
/nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5/share/smalltalk/examples/shell: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rkdadfn2sccnrkx3v53pv6jfbh0rk16z-gnu-smalltalk-3.2.5...
```
