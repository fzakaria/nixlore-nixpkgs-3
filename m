From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.1.1 -> 1.2.0
Date: Tue, 13 Mar 2018 17:35:39 +0000
Message-ID: <36916.c372752667@nixpkgs.nixlore.dev>
In-Reply-To: <36916@nixpkgs.nixlore.dev>
References: <36916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36916#issuecomment-372752667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36916&attempt_id=c3281914-f085-4938-aeee-d2c7b2686b45)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0/share/qutebrowser/userscripts/dmenu_qutebrowser: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0/share/qutebrowser/userscripts/format_json: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-qutebrowser-1.2.0.drv-0 in /nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0...
wrapping `/nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/9hgcp7cgmvvdpihpvjkgn3qhg0n3bzv2-qutebrowser-1.2.0
```
