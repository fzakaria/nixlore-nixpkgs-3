From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.4 -> 2.1.1
Date: Mon, 21 May 2018 20:21:29 +0000
Message-ID: <40888.c390770479@nixpkgs.nixlore.dev>
In-Reply-To: <40888@nixpkgs.nixlore.dev>
References: <40888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40888#issuecomment-390770479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40888&attempt_id=8ff1e7de-f202-485c-a330-36e9ec27e215)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/09kc8b50qjv7r5nwwnw6hkkjzc8ahsvk-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/09kc8b50qjv7r5nwwnw6hkkjzc8ahsvk-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh -"
/nix/store/09kc8b50qjv7r5nwwnw6hkkjzc8ahsvk-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/09kc8b50qjv7r5nwwnw6hkkjzc8ahsvk-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/qfh0axi55q9aqzb4i5h1i9g2x9hyr68z-ruby-2.4.4/bin/ruby"
/nix/store/09kc8b50qjv7r5nwwnw6hkkjzc8ahsvk-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/qfh0axi55q9aqzb4i5h1i9g2x9hyr68z-ruby-2.4.4/bin/ruby"
/nix/store/09kc8b50qjv7r5nwwnw6hkkjzc8ahsvk-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/09kc8b50qjv7r5nwwnw6hkkjzc8ahsvk-vagrant-2.1.1...
running install tests
Vagrant smoke check passed
/nix/store/09kc8b50qjv7r5nwwnw6hkkjzc8ahsvk-vagrant-2.1.1
```
