From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.4.5 -> 2.4.6
Date: Thu, 26 Apr 2018 19:06:02 +0000
Message-ID: <39531.c384756264@nixpkgs.nixlore.dev>
In-Reply-To: <39531@nixpkgs.nixlore.dev>
References: <39531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39531#issuecomment-384756264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39531&attempt_id=40b5c4d6-9a6f-4e6c-8b3d-e23c23d6ea28)

Attempted: openvpn

Partial log (click to expand)
```
/nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/home.up: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/openvpn-shutdown.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/openvpn-startup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/office.up: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/share/doc/openvpn/examples/sample-keys/gen-sample-keys.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/share/doc/openvpn/examples/sample-scripts/bridge-stop: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/share/doc/openvpn/examples/sample-scripts/bridge-start: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6...
moving /nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/sbin/* to /nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6/bin
/nix/store/5hj70y409c0b01zmx4rddiicgq7jajb2-openvpn-2.4.6
```
