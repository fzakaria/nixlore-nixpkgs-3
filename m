From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.2 -> 2.1.1
Date: Wed, 23 May 2018 07:37:38 +0000
Message-ID: <40972.c391250586@nixpkgs.nixlore.dev>
In-Reply-To: <40972@nixpkgs.nixlore.dev>
References: <40972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40972#issuecomment-391250586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40972&attempt_id=b8ea27df-f6bb-4bac-932d-fefbe72481da)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/lhsvy9s58baf2aggas2ni6401xb8x7a8-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/kvhi4g2m2q9qwrq5s62a1jacr8cmk91c-ruby-2.4.4/bin/ruby"
/nix/store/lhsvy9s58baf2aggas2ni6401xb8x7a8-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh -"
/nix/store/lhsvy9s58baf2aggas2ni6401xb8x7a8-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/lhsvy9s58baf2aggas2ni6401xb8x7a8-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/lhsvy9s58baf2aggas2ni6401xb8x7a8-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/lhsvy9s58baf2aggas2ni6401xb8x7a8-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/lhsvy9s58baf2aggas2ni6401xb8x7a8-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
running install tests
Vagrant smoke check passed
/nix/store/lhsvy9s58baf2aggas2ni6401xb8x7a8-vagrant-2.1.1
```
