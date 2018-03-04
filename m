From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix vagrant 2.0.2
Date: Sun, 04 Mar 2018 07:45:48 +0000
Message-ID: <36283.c370208856@nixpkgs.nixlore.dev>
In-Reply-To: <36283@nixpkgs.nixlore.dev>
References: <36283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36283#issuecomment-370208856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36283&attempt_id=5bd5f451-9e6e-4b03-8e28-97ce5f676bfe)

Partial log (click to expand)
```
/nix/store/m1l516c43x2a7ikhyl6abbcls4yzz18b-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/m1l516c43x2a7ikhyl6abbcls4yzz18b-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/m1l516c43x2a7ikhyl6abbcls4yzz18b-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
/nix/store/m1l516c43x2a7ikhyl6abbcls4yzz18b-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/m1l516c43x2a7ikhyl6abbcls4yzz18b-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/m1l516c43x2a7ikhyl6abbcls4yzz18b-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/m1l516c43x2a7ikhyl6abbcls4yzz18b-vagrant-2.0.2...
running install tests
Vagrant smoke check passed
/nix/store/m1l516c43x2a7ikhyl6abbcls4yzz18b-vagrant-2.0.2
```
