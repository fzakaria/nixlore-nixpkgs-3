From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.1 -> 2.0.2
Date: Wed, 28 Feb 2018 18:08:49 +0000
Message-ID: <36081.c369329509@nixpkgs.nixlore.dev>
In-Reply-To: <36081@nixpkgs.nixlore.dev>
References: <36081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36081#issuecomment-369329509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36081&attempt_id=9a2d96d7-d70b-45e6-a2b0-34492b06da62)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2
/nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
/nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
/nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6hx1p4ci13bdg9ska62m1az888bz29sz-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2...
/nix/store/8s7naa6wjsbsx15bsn5qz49s9bvi73ip-vagrant-2.0.2
```
