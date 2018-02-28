From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.0-rc3 -> 7.0.1
Date: Wed, 28 Feb 2018 05:04:21 +0000
Message-ID: <36065.c369122731@nixpkgs.nixlore.dev>
In-Reply-To: <36065@nixpkgs.nixlore.dev>
References: <36065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36065#issuecomment-369122731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36065&attempt_id=a0facee9-7004-4a00-87a8-99fa157e482f)

Partial log (click to expand)
```
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/Tribler/Core/DecentralizedTracking/pymdht/ui/DEPRECATED_pymdht_daemon.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/Tribler/Core/DecentralizedTracking/pymdht/run_pymdht_node.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/Tribler/Core/DecentralizedTracking/pymdht/release_tools/check_bootstrap.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/Tribler/Core/DecentralizedTracking/pymdht/release_tools/get_nodes_from_state.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/Tribler/Core/DecentralizedTracking/pymdht/release_tools/crawl_nodes.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/Tribler/Core/DecentralizedTracking/pymdht/release_tools/crawl24.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/Tribler/Core/DecentralizedTracking/pymdht/geo/geolitecityupdate.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/Tribler/Main/Build/update_version_from_git.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1/TriblerGUI/vlc.py: interpreter directive changed from " /usr/bin/python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-tribler-7.0.1.drv-0 in /nix/store/i8j96ydz0icrr9cbhfclpavivw0k9iy0-tribler-7.0.1...
```
