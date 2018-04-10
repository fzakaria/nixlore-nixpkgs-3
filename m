From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Tue, 10 Apr 2018 16:50:51 +0000
Message-ID: <38690.c380171365@nixpkgs.nixlore.dev>
In-Reply-To: <38690@nixpkgs.nixlore.dev>
References: <38690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38690#issuecomment-380171365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38690&attempt_id=883f7ef6-54e4-4ee6-845b-145445bd8a35)

Attempted: tribler

Partial log (click to expand)
```
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/Tribler/Core/DecentralizedTracking/pymdht/scripts/crawler.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/Tribler/dispersy/tool/createkey.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python2"
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/Tribler/dispersy/scripts/start_tracker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/Tribler/Test/API/test_api.sh: interpreter directive changed from "/bin/sh -x" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh -x"
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/Tribler/Test/test.sh: interpreter directive changed from "/bin/sh -x" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh -x"
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/debian/rules: interpreter directive changed from "/usr/bin/make -f" to "/nix/store/qz5lb9xwxy8rws569ra7v0i1asbk4g1l-gnumake-4.2.1/bin/make -f"
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/debian/bin/tribler: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/mac/makedistmac_64bit.sh: interpreter directive changed from "/bin/sh -xe" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh -xe"
/nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2/TriblerGUI/vlc.py: interpreter directive changed from " /usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-tribler-7.0.2.drv-0 in /nix/store/sbywl6vzw62kbgipqbrc1phjx0knwis0-tribler-7.0.2...
```
