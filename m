From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Fri, 05 Oct 2018 16:40:42 +0000
Message-ID: <47519.c427427070@nixpkgs.nixlore.dev>
In-Reply-To: <47519@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#issuecomment-427427070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47519&attempt_id=33f41377-e3d6-45e4-8a49-f5e0f2a79d97)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/vlkqry0q5zy15mr4fjj2xzhf8axp3pv0-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/vlkqry0q5zy15mr4fjj2xzhf8axp3pv0-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh -"
/nix/store/vlkqry0q5zy15mr4fjj2xzhf8axp3pv0-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/vlkqry0q5zy15mr4fjj2xzhf8axp3pv0-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7zjkzc17n2r3jhdqjrqss10bbgwk67bf-ruby-2.5.1/bin/ruby"
/nix/store/vlkqry0q5zy15mr4fjj2xzhf8axp3pv0-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7zjkzc17n2r3jhdqjrqss10bbgwk67bf-ruby-2.5.1/bin/ruby"
/nix/store/vlkqry0q5zy15mr4fjj2xzhf8axp3pv0-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/vlkqry0q5zy15mr4fjj2xzhf8axp3pv0-vagrant-2.1.2...
running install tests
Vagrant smoke check passed
/nix/store/vlkqry0q5zy15mr4fjj2xzhf8axp3pv0-vagrant-2.1.2
```
