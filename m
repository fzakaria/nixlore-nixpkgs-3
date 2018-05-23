From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.2 -> 2.1.1
Date: Wed, 23 May 2018 07:38:05 +0000
Message-ID: <40972.c391250702@nixpkgs.nixlore.dev>
In-Reply-To: <40972@nixpkgs.nixlore.dev>
References: <40972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40972#issuecomment-391250702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40972&attempt_id=df6d0846-5aa0-4f47-8f47-05efad17ba24)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/9g7wc84kv66135p78lc243sqij9qhkpb-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
/nix/store/9g7wc84kv66135p78lc243sqij9qhkpb-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/hmahgll2dvrf91ljaqg7acrb2yndka70-ruby-2.4.4/bin/ruby"
/nix/store/9g7wc84kv66135p78lc243sqij9qhkpb-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/9g7wc84kv66135p78lc243sqij9qhkpb-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/9g7wc84kv66135p78lc243sqij9qhkpb-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/9g7wc84kv66135p78lc243sqij9qhkpb-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/9g7wc84kv66135p78lc243sqij9qhkpb-vagrant-2.1.1...
running install tests
Vagrant smoke check passed
/nix/store/9g7wc84kv66135p78lc243sqij9qhkpb-vagrant-2.1.1
```
