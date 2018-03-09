From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.4.4 -> 2.4.5
Date: Fri, 09 Mar 2018 13:53:36 +0000
Message-ID: <36647.c371817969@nixpkgs.nixlore.dev>
In-Reply-To: <36647@nixpkgs.nixlore.dev>
References: <36647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36647#issuecomment-371817969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36647&attempt_id=7df1c98d-be69-475d-9366-6e46c934c360)

Partial log (click to expand)
```
/nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/office.up: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/openvpn-shutdown.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/firewall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/home.up: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/openvpn-startup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/share/doc/openvpn/examples/sample-scripts/bridge-start: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/share/doc/openvpn/examples/sample-scripts/bridge-stop: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/share/doc/openvpn/examples/sample-keys/gen-sample-keys.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-openvpn-2.4.5.drv-0 in /nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5...
moving /nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/sbin/* to /nix/store/a2wdxd4c08b1gilnj2mcvkmvpnqxw942-openvpn-2.4.5/bin
```
