From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Wed, 07 Nov 2018 08:10:48 +0000
Message-ID: <49220.c436539155@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-436539155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49220&attempt_id=a4160ea3-f93d-47f4-a4c3-a7e8f272fc2a)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/bin/ruby"
/nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/bin/ruby"
/nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0/lib/ruby/gems/2.5.0/gems/vagrant-2.2.0/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0...
running install tests
Vagrant smoke check passed
/nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0
```
