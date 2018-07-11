From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshguard: 2.1.0 -> 2.2.0
Date: Wed, 11 Jul 2018 07:36:51 +0000
Message-ID: <43325.c404074177@nixpkgs.nixlore.dev>
In-Reply-To: <43325@nixpkgs.nixlore.dev>
References: <43325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43325#issuecomment-404074177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43325&attempt_id=f9de0854-786f-42bc-96d3-6e67a5cae42a)

Attempted: sshguard

Partial log (click to expand)
```
/nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/libexec/sshg-fw-iptables: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/libexec/sshg-logtail: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/libexec/sshg-fw-ipset: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/libexec/sshg-fw-nft-sets: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/libexec/sshg-fw-null: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/libexec/sshg-fw-ipfw: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/libexec/sshg-fw-firewalld: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/libexec/sshg-fw-ipfilter: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-sshguard-2.2.0.drv-0 in /nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0...
moving /nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/sbin/* to /nix/store/b1jvil6r37qm02k41mfbp1wmg69j1czv-sshguard-2.2.0/bin
```
