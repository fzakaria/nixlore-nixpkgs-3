From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix nfs support
Date: Mon, 03 Sep 2018 20:28:18 +0000
Message-ID: <46006.c418188670@nixpkgs.nixlore.dev>
In-Reply-To: <46006@nixpkgs.nixlore.dev>
References: <46006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46006#issuecomment-418188670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46006&attempt_id=a4adb8f5-3620-412a-836b-e12f490fed07)

Attempted: kodi

Partial log (click to expand)
```
/nix/store/v7kr9w76qfhm5h7hchvarw1k95v4b7ws-kodi-17.6/lib/python2.7/dist-packages/kodi/ps3/sixpair.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/v7kr9w76qfhm5h7hchvarw1k95v4b7ws-kodi-17.6/lib/python2.7/dist-packages/kodi/zeroconf.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/v7kr9w76qfhm5h7hchvarw1k95v4b7ws-kodi-17.6/lib/python2.7/dist-packages/kodi/ps3_remote.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/v7kr9w76qfhm5h7hchvarw1k95v4b7ws-kodi-17.6/lib/python2.7/dist-packages/kodi/xbmcclient.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/v7kr9w76qfhm5h7hchvarw1k95v4b7ws-kodi-17.6...
running install tests
17.6 Git:20171115 Media Center Kodi
Copyright (C) 2005-2013 Team Kodi - http://kodi.tv
building '/nix/store/awgh3ifxbywgfigsl7hfyp56xvzikwhx-kodi-17.6.drv'...
ln: failed to create symbolic link '/nix/store/d1a1rc0a6yqav0qw0icqgnfgidixzswy-kodi-17.6/share/kodi/./addons': File exists
```
