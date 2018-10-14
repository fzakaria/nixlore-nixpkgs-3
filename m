From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.4.2 -> 1.5.1
Date: Sun, 14 Oct 2018 04:03:25 +0000
Message-ID: <48372.c429594743@nixpkgs.nixlore.dev>
In-Reply-To: <48372@nixpkgs.nixlore.dev>
References: <48372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48372#issuecomment-429594743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48372&attempt_id=d49b4578-a550-4655-926e-0578bbbdc07d)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/share/qutebrowser/scripts/testbrowser_webkit.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python3"
/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python3"
/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python3"
/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/share/qutebrowser/scripts/testbrowser_webengine.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python3"
/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/share/qutebrowser/scripts/link_pyqt.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1...
wrapping `/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1
```
