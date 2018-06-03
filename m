From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qutebrowser: 1.2.0 -> 1.3.1
Date: Sun, 03 Jun 2018 20:29:53 +0000
Message-ID: <41427.c394189043@nixpkgs.nixlore.dev>
In-Reply-To: <41427@nixpkgs.nixlore.dev>
References: <41427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41427#issuecomment-394189043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41427&attempt_id=b0825845-eabe-441d-bf61-52a128affc06)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1/share/qutebrowser/userscripts/taskadd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1/share/qutebrowser/userscripts/tor_identity: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ql9052zdcpx0a74d5g85d2qrnjw0hxmz-python3-3.6.5/bin/python3"
/nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1/share/qutebrowser/userscripts/view_in_mpv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ql9052zdcpx0a74d5g85d2qrnjw0hxmz-python3-3.6.5/bin/python3"
/nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ql9052zdcpx0a74d5g85d2qrnjw0hxmz-python3-3.6.5/bin/python3"
/nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ql9052zdcpx0a74d5g85d2qrnjw0hxmz-python3-3.6.5/bin/python3"
/nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1...
wrapping `/nix/store/asxy1q09b9i76h85v9r72p1hd4xprm7f-qutebrowser-1.3.1/bin/.qutebrowser-wrapped'...
postPatchMkspecs
```
