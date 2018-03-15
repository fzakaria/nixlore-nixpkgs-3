From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.2 -> 8.6.3
Date: Thu, 15 Mar 2018 19:42:14 +0000
Message-ID: <37139.c373499311@nixpkgs.nixlore.dev>
In-Reply-To: <37139@nixpkgs.nixlore.dev>
References: <37139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37139#issuecomment-373499311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37139&attempt_id=65d90f72-5f3e-4a2c-a5f2-5710f4c1e724)

Attempted: vips

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3
/nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3/bin/vips-8.6: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3/bin/vipsprofile: interpreter directive changed from "/usr/bin/python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
/nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3/bin/batch_crop: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3/bin/batch_rubber_sheet: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3/bin/batch_image_convert: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3/bin/shrink_width: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3/bin/light_correct: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3...
/nix/store/8vxgfi4cscp1gzrbpa3brbwqv127l4s2-vips-8.6.3
```
