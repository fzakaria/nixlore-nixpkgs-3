From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Sat, 29 Sep 2018 12:14:02 +0000
Message-ID: <47519.c425640375@nixpkgs.nixlore.dev>
In-Reply-To: <47519@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#issuecomment-425640375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47519&attempt_id=02be32c8-e708-4f55-890d-4d7ae470bf97)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/gryk5wf927w8nif4h6v9a1jb607s8ck5-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/gryk5wf927w8nif4h6v9a1jb607s8ck5-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -"
/nix/store/gryk5wf927w8nif4h6v9a1jb607s8ck5-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/gryk5wf927w8nif4h6v9a1jb607s8ck5-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/w2qgcck5ams1h0d5ydmaz8yfq4c1az87-ruby-2.5.1/bin/ruby"
/nix/store/gryk5wf927w8nif4h6v9a1jb607s8ck5-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/w2qgcck5ams1h0d5ydmaz8yfq4c1az87-ruby-2.5.1/bin/ruby"
/nix/store/gryk5wf927w8nif4h6v9a1jb607s8ck5-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/gryk5wf927w8nif4h6v9a1jb607s8ck5-vagrant-2.1.2...
running install tests
Vagrant smoke check passed
/nix/store/gryk5wf927w8nif4h6v9a1jb607s8ck5-vagrant-2.1.2
```
