From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.4.4 -> 2.4.5
Date: Fri, 09 Mar 2018 13:55:02 +0000
Message-ID: <36647.c371818323@nixpkgs.nixlore.dev>
In-Reply-To: <36647@nixpkgs.nixlore.dev>
References: <36647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36647#issuecomment-371818323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36647&attempt_id=3fc74c38-673a-45b9-ada1-276add047c55)

Partial log (click to expand)
```
/nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/share/doc/openvpn/examples/sample-scripts/bridge-stop: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/share/doc/openvpn/examples/sample-keys/gen-sample-keys.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/office.up: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/openvpn-startup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/openvpn-shutdown.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/home.up: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/share/doc/openvpn/examples/sample-config-files/firewall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5...
moving /nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/sbin/* to /nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5/bin
/nix/store/6zsr24jlvazcpqslgr8a22hhnj2sk2a6-openvpn-2.4.5
```
