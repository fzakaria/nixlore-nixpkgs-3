From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.4.5 -> 2.4.6
Date: Thu, 26 Apr 2018 08:46:25 +0000
Message-ID: <39531.c384562723@nixpkgs.nixlore.dev>
In-Reply-To: <39531@nixpkgs.nixlore.dev>
References: <39531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39531#issuecomment-384562723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39531&attempt_id=e7a0a659-5ef0-4923-8017-0e118f53cfe5)

Attempted: openvpn

Partial log (click to expand)
```
/nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/share/doc/openvpn/examples/sample-scripts/bridge-stop: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/share/doc/openvpn/examples/sample-keys/gen-sample-keys.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/office.up: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/openvpn-startup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/openvpn-shutdown.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/home.up: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/firewall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6...
moving /nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/sbin/* to /nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6/bin
/nix/store/93z6vkbhbsijkagaaw1crn9mk4cb2j7k-openvpn-2.4.6
```
