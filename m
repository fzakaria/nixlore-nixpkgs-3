From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.4.5 -> 2.4.6
Date: Thu, 26 Apr 2018 08:45:08 +0000
Message-ID: <39531.c384562305@nixpkgs.nixlore.dev>
In-Reply-To: <39531@nixpkgs.nixlore.dev>
References: <39531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39531#issuecomment-384562305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39531&attempt_id=00093edc-38a4-4d30-928f-389c2a2b0fd2)

Attempted: openvpn

Partial log (click to expand)
```
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/share/doc/openvpn/examples/sample-scripts/bridge-start: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/share/doc/openvpn/examples/sample-scripts/bridge-stop: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/office.up: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/firewall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/home.up: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/openvpn-shutdown.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/share/doc/openvpn/examples/sample-config-files/openvpn-startup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/share/doc/openvpn/examples/sample-keys/gen-sample-keys.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
moving /nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/sbin/* to /nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6/bin
/nix/store/7dnws8lnvjxns12v8gr2jr9v5a1c701p-openvpn-2.4.6
```
