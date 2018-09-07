From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avfs: 1.0.5 -> 1.0.6
Date: Fri, 07 Sep 2018 09:26:19 +0000
Message-ID: <46306.c419380071@nixpkgs.nixlore.dev>
In-Reply-To: <46306@nixpkgs.nixlore.dev>
References: <46306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46306#issuecomment-419380071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46306&attempt_id=24281fc3-6ceb-48c2-8205-c89320bcbbc3)

Attempted: avfs

Partial log (click to expand)
```
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6/lib/avfs/extfs/uadf: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6/lib/avfs/extfs/trpm: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6/lib/avfs/extfs/uxdms: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6/bin/avfs-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6/bin/mountavfs: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6/bin/davpass: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6/bin/ftppass: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6/bin/umountavfs: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6...
/nix/store/ibdpbhzlh7y7r4ym0xw4hwavv2b4l3gz-avfs-1.0.6
```
