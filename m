From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: mark bundler as system plugin
Date: Tue, 28 Aug 2018 06:20:36 +0000
Message-ID: <45693.c416464835@nixpkgs.nixlore.dev>
In-Reply-To: <45693@nixpkgs.nixlore.dev>
References: <45693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45693#issuecomment-416464835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45693&attempt_id=b0969ddd-a2d1-4ac9-8553-a634c7d5c40f)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/45c0j9j4v7wbnfqnnmirl9f2w90a3mvy-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/45c0j9j4v7wbnfqnnmirl9f2w90a3mvy-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -"
/nix/store/45c0j9j4v7wbnfqnnmirl9f2w90a3mvy-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/45c0j9j4v7wbnfqnnmirl9f2w90a3mvy-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wky3nf0x34sm90rknmwmn4w54s7j1yrh-ruby-2.4.4/bin/ruby"
/nix/store/45c0j9j4v7wbnfqnnmirl9f2w90a3mvy-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wky3nf0x34sm90rknmwmn4w54s7j1yrh-ruby-2.4.4/bin/ruby"
/nix/store/45c0j9j4v7wbnfqnnmirl9f2w90a3mvy-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/45c0j9j4v7wbnfqnnmirl9f2w90a3mvy-vagrant-2.1.2...
running install tests
Vagrant smoke check passed
/nix/store/45c0j9j4v7wbnfqnnmirl9f2w90a3mvy-vagrant-2.1.2
```
