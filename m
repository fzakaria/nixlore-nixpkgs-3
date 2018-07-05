From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: Add support to build without QT
Date: Thu, 05 Jul 2018 15:20:01 +0000
Message-ID: <42876.c402758537@nixpkgs.nixlore.dev>
In-Reply-To: <42876@nixpkgs.nixlore.dev>
References: <42876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42876#issuecomment-402758537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42876&attempt_id=6e76b737-2c6e-4508-b1dc-8b111cf4b059)

Attempted: recoll

Partial log (click to expand)
```
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7/share/recoll/filters/rclsiduxman: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7/share/recoll/filters/rclscribus: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7/share/recoll/filters/rclaudio: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7/share/recoll/filters/rclinfo: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7/share/recoll/filters/rclzip: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7/share/recoll/filters/rcldia: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7/share/recoll/filters/rclimg.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7/share/recoll/filters/rclpdf.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7...
/nix/store/8kb5yrmmhjga9m4gy42akk6im0lrnlf4-recoll-1.23.7
```
