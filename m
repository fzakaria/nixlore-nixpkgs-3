From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qutebrowser: patch all python scripts
Date: Wed, 12 Sep 2018 02:11:57 +0000
Message-ID: <46556.c420488152@nixpkgs.nixlore.dev>
In-Reply-To: <46556@nixpkgs.nixlore.dev>
References: <46556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46556#issuecomment-420488152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46556&attempt_id=0e7a09f7-f9cf-4c19-912f-e562d721cea2)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2/share/qutebrowser/scripts/testbrowser_webkit.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2/share/qutebrowser/scripts/testbrowser_webengine.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2/share/qutebrowser/scripts/link_pyqt.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2...
wrapping `/nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/bssx4lqhfcs6vlhi85viz47ibs1s58iq-qutebrowser-1.4.2
```
