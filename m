From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vips: 8.6.5 -> 8.7.0
Date: Thu, 20 Sep 2018 09:49:38 +0000
Message-ID: <46945.c423118313@nixpkgs.nixlore.dev>
In-Reply-To: <46945@nixpkgs.nixlore.dev>
References: <46945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46945#issuecomment-423118313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46945&attempt_id=dd1d3558-dc87-4c74-91c5-58b3c1ff215b)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0
/nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0/bin/vips-8.7: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python2"
/nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0...
/nix/store/14x5kf50lx8fxjzbivpxmjpl0bxv688s-vips-8.7.0
```
