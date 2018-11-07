From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Wed, 07 Nov 2018 08:05:52 +0000
Message-ID: <49220.c436537993@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-436537993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49220&attempt_id=80550291-ffee-4a9c-ac6d-b2ed3e0ff387)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/82n3zdlkn1izb8mf57h7prw2f3bcwm89-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7q6hflyldr1yay11rl3hqb7yl42242s7-ruby-2.5.3/bin/ruby"
/nix/store/82n3zdlkn1izb8mf57h7prw2f3bcwm89-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7q6hflyldr1yay11rl3hqb7yl42242s7-ruby-2.5.3/bin/ruby"
/nix/store/82n3zdlkn1izb8mf57h7prw2f3bcwm89-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/82n3zdlkn1izb8mf57h7prw2f3bcwm89-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh -"
/nix/store/82n3zdlkn1izb8mf57h7prw2f3bcwm89-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/82n3zdlkn1izb8mf57h7prw2f3bcwm89-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/82n3zdlkn1izb8mf57h7prw2f3bcwm89-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
running install tests
Vagrant smoke check passed
/nix/store/82n3zdlkn1izb8mf57h7prw2f3bcwm89-vagrant-2.2.0
```
