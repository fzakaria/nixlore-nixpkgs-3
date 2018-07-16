From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: update deps for 2.1.2
Date: Mon, 16 Jul 2018 17:31:19 +0000
Message-ID: <43620.c405324666@nixpkgs.nixlore.dev>
In-Reply-To: <43620@nixpkgs.nixlore.dev>
References: <43620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43620#issuecomment-405324666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43620&attempt_id=142817a3-046b-478d-8263-8fcfcc967e02)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/f8b0i0ia3ak2f371mddx5vvg3gp76dc7-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/f8b0i0ia3ak2f371mddx5vvg3gp76dc7-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh -"
/nix/store/f8b0i0ia3ak2f371mddx5vvg3gp76dc7-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/f8b0i0ia3ak2f371mddx5vvg3gp76dc7-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ra2wzisr8lkvgkkvlx4sfrd0q9dqn9k5-ruby-2.4.4/bin/ruby"
/nix/store/f8b0i0ia3ak2f371mddx5vvg3gp76dc7-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ra2wzisr8lkvgkkvlx4sfrd0q9dqn9k5-ruby-2.4.4/bin/ruby"
/nix/store/f8b0i0ia3ak2f371mddx5vvg3gp76dc7-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/f8b0i0ia3ak2f371mddx5vvg3gp76dc7-vagrant-2.1.2...
running install tests
Vagrant smoke check passed
/nix/store/f8b0i0ia3ak2f371mddx5vvg3gp76dc7-vagrant-2.1.2
```
