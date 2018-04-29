From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 1.14.6 -> 1.16.1
Date: Sun, 29 Apr 2018 18:07:47 +0000
Message-ID: <39597.c385269891@nixpkgs.nixlore.dev>
In-Reply-To: <39597@nixpkgs.nixlore.dev>
References: <39597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39597#issuecomment-385269891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39597&attempt_id=e8856ba6-a4ec-4e25-bc15-231079bfbfba)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/p0yjds911h40x4gnr0yqdiqbdmzrs0qq-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/xvvy38x18nb9fw1rd9h1gdq94hasgq4w-ruby-2.4.4/bin/ruby"
/nix/store/p0yjds911h40x4gnr0yqdiqbdmzrs0qq-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/bash"
/nix/store/p0yjds911h40x4gnr0yqdiqbdmzrs0qq-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/sh -"
/nix/store/p0yjds911h40x4gnr0yqdiqbdmzrs0qq-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/bash"
/nix/store/p0yjds911h40x4gnr0yqdiqbdmzrs0qq-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/bash"
/nix/store/p0yjds911h40x4gnr0yqdiqbdmzrs0qq-vagrant-2.0.4/lib/ruby/gems/2.4.0/gems/vagrant-2.0.4/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/p0yjds911h40x4gnr0yqdiqbdmzrs0qq-vagrant-2.0.4...
running install tests
Vagrant smoke check passed
/nix/store/p0yjds911h40x4gnr0yqdiqbdmzrs0qq-vagrant-2.0.4
```
