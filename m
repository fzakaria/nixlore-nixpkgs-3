From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Wed, 07 Nov 2018 08:37:26 +0000
Message-ID: <49220.c436546121@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-436546121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49220&attempt_id=023f746c-e711-4abf-bace-39ab976b516f)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -"
/nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/bin/ruby"
/nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/bin/ruby"
/nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0...
running install tests
Vagrant smoke check passed
/nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0
```
