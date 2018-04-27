From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 1.14.6 -> 1.16.1
Date: Fri, 27 Apr 2018 12:39:56 +0000
Message-ID: <39597.c384958206@nixpkgs.nixlore.dev>
In-Reply-To: <39597@nixpkgs.nixlore.dev>
References: <39597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39597#issuecomment-384958206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39597&attempt_id=3c7051cf-a1c9-4a4d-9b3d-ca6e5a49f5be)

Attempted: bundler, vagrant

Partial log (click to expand)
```
/nix/store/j1a12jn4ijrav623ddkl8q9vc93bv69g-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/bash"
/nix/store/j1a12jn4ijrav623ddkl8q9vc93bv69g-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/bash"
/nix/store/j1a12jn4ijrav623ddkl8q9vc93bv69g-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/bash"
/nix/store/j1a12jn4ijrav623ddkl8q9vc93bv69g-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/test/vagrant-spec/.runner-vmware.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/bash"
/nix/store/j1a12jn4ijrav623ddkl8q9vc93bv69g-ruby2.4.4-vagrant-2.0.4/lib/ruby/gems/2.4.0/bundler/gems/vagrant-6a6805f284df/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/axf1bsmkzs2ckj68ihr5dhdi8z0sgwd9-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/j1a12jn4ijrav623ddkl8q9vc93bv69g-ruby2.4.4-vagrant-2.0.4...
building '/nix/store/wjbwdp1c1qxqwhmnxr44fbxpmbvdw4ff-vagrant-2.0.4.drv'...
created 137 symlinks in user environment
cannot build derivation '/nix/store/c3k4rmhxdsl12vmzpwqw9q6iv68gclcn-vagrant-2.0.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/c3k4rmhxdsl12vmzpwqw9q6iv68gclcn-vagrant-2.0.4.drv' failed
```
