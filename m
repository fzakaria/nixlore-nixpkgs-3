From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Sat, 27 Oct 2018 16:32:48 +0000
Message-ID: <47306.c433635172@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#issuecomment-433635172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47306&attempt_id=04919637-2880-4567-b893-168487762690)

Attempted: tests.systemd, tests.rsyslogd

Partial log (click to expand)
```
cannot build derivation '/nix/store/l3x2fhbcwkd2dvhd7k6nmvx54jzq9z1m-lightdm-gtk-greeter.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hajd0gm8b012a1cqj3jkk041fvymzpy4-lightdm.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sn64350bhf3j3ny04w19r3f93iiigpv9-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x5bvab3mn1z6f15zmakb2204s6qnfkpn-nixos-system-machine-19.03.git.7d508ca.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k442a5dcg9rmq01ag1k7k7fk7zl0f6kv-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/563bg2lc769lqrhv5i40lzzwgm08k5lx-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qnvc6mxddl6z5mwmxb8cix70ifqx4wah-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sinnn7k5xkmm83rhn9cs7di54my6c0jn-nixos-test-driver-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/027sg6k9gj35l7vhdlyl1wkiksfvjyql-vm-test-run-systemd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/027sg6k9gj35l7vhdlyl1wkiksfvjyql-vm-test-run-systemd.drv' failed
```
