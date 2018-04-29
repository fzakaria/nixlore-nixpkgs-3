From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 1.14.6 -> 1.16.1
Date: Sun, 29 Apr 2018 19:16:31 +0000
Message-ID: <39597.c385274352@nixpkgs.nixlore.dev>
In-Reply-To: <39597@nixpkgs.nixlore.dev>
References: <39597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39597#issuecomment-385274352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39597&attempt_id=5797c4f8-f2ca-402c-a4f2-26c7d98a1920)

Attempted: bundler, vagrant

Partial log (click to expand)
```
/nix/store/30yk8n5rwahpf8y4kb9yf12c5vf7ydgs-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/91hqfj1slg9rdr0r6aka5g54yi1wjkv3-bash-4.4-p19/bin/sh -"
/nix/store/30yk8n5rwahpf8y4kb9yf12c5vf7ydgs-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/91hqfj1slg9rdr0r6aka5g54yi1wjkv3-bash-4.4-p19/bin/bash"
/nix/store/30yk8n5rwahpf8y4kb9yf12c5vf7ydgs-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/y5mf8jvg8s7qp0q4f8cvidza2bzsqyw5-ruby-2.4.4/bin/ruby"
/nix/store/30yk8n5rwahpf8y4kb9yf12c5vf7ydgs-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/y5mf8jvg8s7qp0q4f8cvidza2bzsqyw5-ruby-2.4.4/bin/ruby"
/nix/store/30yk8n5rwahpf8y4kb9yf12c5vf7ydgs-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/91hqfj1slg9rdr0r6aka5g54yi1wjkv3-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/30yk8n5rwahpf8y4kb9yf12c5vf7ydgs-vagrant-2.0.4...
running install tests
Vagrant smoke check passed
/nix/store/17isrzlq932nh9c8djfvvgcbax8bf9ar-bundler-1.16.1
/nix/store/30yk8n5rwahpf8y4kb9yf12c5vf7ydgs-vagrant-2.0.4
```
