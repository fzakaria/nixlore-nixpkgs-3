From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.49 -> 5.50
Date: Wed, 06 Jun 2018 14:37:53 +0000
Message-ID: <41583.c395091846@nixpkgs.nixlore.dev>
In-Reply-To: <41583@nixpkgs.nixlore.dev>
References: <41583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41583#issuecomment-395091846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41583&attempt_id=9ecbb589-6ece-49ac-abd1-64b7427eb7a9)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/51jd2ng0afzfvsjv1bx1pxl60258b8cm-bluez-5.50-test...
/nix/store/yccgiayvk82zn2p85ym526db1djsl4mp-bluez-5.50
```
