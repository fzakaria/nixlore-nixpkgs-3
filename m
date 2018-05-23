From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.2 -> 2.1.1
Date: Wed, 23 May 2018 07:37:00 +0000
Message-ID: <40972.c391250412@nixpkgs.nixlore.dev>
In-Reply-To: <40972@nixpkgs.nixlore.dev>
References: <40972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40972#issuecomment-391250412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40972&attempt_id=159a248e-07da-4d0c-bde8-13bc3152dd8f)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/avpafbfayabaj08x01c21qk026j9rn5r-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/avpafbfayabaj08x01c21qk026j9rn5r-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh -"
/nix/store/avpafbfayabaj08x01c21qk026j9rn5r-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/avpafbfayabaj08x01c21qk026j9rn5r-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/55rxfmkkw672kfwwpk6c26vbk4pmdsji-ruby-2.4.4/bin/ruby"
/nix/store/avpafbfayabaj08x01c21qk026j9rn5r-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/55rxfmkkw672kfwwpk6c26vbk4pmdsji-ruby-2.4.4/bin/ruby"
/nix/store/avpafbfayabaj08x01c21qk026j9rn5r-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/avpafbfayabaj08x01c21qk026j9rn5r-vagrant-2.1.1...
running install tests
Vagrant smoke check passed
/nix/store/avpafbfayabaj08x01c21qk026j9rn5r-vagrant-2.1.1
```
