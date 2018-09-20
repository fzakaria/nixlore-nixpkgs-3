From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vips: 8.6.5 -> 8.7.0
Date: Thu, 20 Sep 2018 09:44:26 +0000
Message-ID: <46945.c423116499@nixpkgs.nixlore.dev>
In-Reply-To: <46945@nixpkgs.nixlore.dev>
References: <46945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46945#issuecomment-423116499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46945&attempt_id=8572d7fa-e2d9-430a-baad-1d8415c3998b)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0
/nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0/bin/vips-8.7: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python2"
/nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0...
/nix/store/wsnqli8w6wrlfyn65agxcwbb4vp6rfxs-vips-8.7.0
```
