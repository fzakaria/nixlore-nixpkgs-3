From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshguard: 2.1.0 -> 2.2.0
Date: Wed, 11 Jul 2018 07:37:06 +0000
Message-ID: <43325.c404074267@nixpkgs.nixlore.dev>
In-Reply-To: <43325@nixpkgs.nixlore.dev>
References: <43325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43325#issuecomment-404074267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43325&attempt_id=0d54f3df-9d3b-4421-966b-4c71b2fc254d)

Attempted: sshguard

Partial log (click to expand)
```
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/libexec/sshg-fw-ipfilter: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/libexec/sshg-fw-ipfw: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/libexec/sshg-fw-ipset: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/libexec/sshg-fw-iptables: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/libexec/sshg-fw-nft-sets: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/libexec/sshg-fw-null: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/libexec/sshg-fw-pf: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/libexec/sshg-logtail: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/sbin/sshguard: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
moving /nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/sbin/* to /nix/store/3gl7mizir96590xrha0yl0qmnijz7pky-sshguard-2.2.0/bin
```
