From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 1.14.6 -> 1.16.1
Date: Fri, 27 Apr 2018 10:28:09 +0000
Message-ID: <39597.c384931609@nixpkgs.nixlore.dev>
In-Reply-To: <39597@nixpkgs.nixlore.dev>
References: <39597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39597#issuecomment-384931609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39597&attempt_id=0c0bac18-4c27-4c0f-9310-fb07fdceaf86)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/6hlc3x1r9bxfj43g3rpcbrqyvhkk7y9b-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/522ligjgrfhf2yfvy9xq7l1s788mwpwz-bash-4.4-p19/bin/bash"
/nix/store/6hlc3x1r9bxfj43g3rpcbrqyvhkk7y9b-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wjxfq8spr9r5bydzki9pxrz07pk2dx1h-ruby-2.4.4/bin/ruby"
/nix/store/6hlc3x1r9bxfj43g3rpcbrqyvhkk7y9b-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/522ligjgrfhf2yfvy9xq7l1s788mwpwz-bash-4.4-p19/bin/sh -"
/nix/store/6hlc3x1r9bxfj43g3rpcbrqyvhkk7y9b-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/522ligjgrfhf2yfvy9xq7l1s788mwpwz-bash-4.4-p19/bin/bash"
/nix/store/6hlc3x1r9bxfj43g3rpcbrqyvhkk7y9b-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bin/vagrant: interpreter directive changed from " ruby" to "/nix/store/wjxfq8spr9r5bydzki9pxrz07pk2dx1h-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/6hlc3x1r9bxfj43g3rpcbrqyvhkk7y9b-ruby2.4.4-vagrant-2.0.4...
building '/nix/store/blxmv76v5pxdxqvck7bkyn06s36vh54z-vagrant-2.0.4.drv'...
created 137 symlinks in user environment
cannot build derivation '/nix/store/xb62azi2v1crk2hrx0v876zpvg61ka1b-vagrant-2.0.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xb62azi2v1crk2hrx0v876zpvg61ka1b-vagrant-2.0.4.drv' failed
```
