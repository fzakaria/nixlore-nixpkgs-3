From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: 3.18.3 -> 3.18.5
Date: Fri, 29 Jun 2018 07:16:37 +0000
Message-ID: <41954.c401269676@nixpkgs.nixlore.dev>
In-Reply-To: <41954@nixpkgs.nixlore.dev>
References: <41954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41954#issuecomment-401269676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41954&attempt_id=dca20029-126f-499a-aab4-682bfaeb09d2)

Attempted: hplip

The following builds were skipped because they don't evaluate on x86_64-linux: hplipWithPlugin

Partial log (click to expand)
```
/nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5/share/hplip/testpage.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5/share/hplip/timedate.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5/share/hplip/toolbox.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5/share/hplip/uninstall.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5/share/hplip/unload.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5/share/hplip/upgrade.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5/share/hplip/wificonfig.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5...
postPatchMkspecs
/nix/store/ghw5p5brzmfssvs945gkm6qkada349dy-hplip-3.18.5
```
