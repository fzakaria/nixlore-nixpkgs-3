From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.1.1 -> 2.1.2
Date: Thu, 12 Jul 2018 15:33:01 +0000
Message-ID: <43416.c404553894@nixpkgs.nixlore.dev>
In-Reply-To: <43416@nixpkgs.nixlore.dev>
References: <43416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43416#issuecomment-404553894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43416&attempt_id=0e66390f-05b4-49f4-9e9a-bc9f467e9391)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/8ay25mcmw1fmdvz5sahq14qljxf15ydm-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/i0kmp30s644ayglfzwchm2x1i5arwxjs-ruby-2.4.4/bin/ruby"
/nix/store/8ay25mcmw1fmdvz5sahq14qljxf15ydm-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/i0kmp30s644ayglfzwchm2x1i5arwxjs-ruby-2.4.4/bin/ruby"
/nix/store/8ay25mcmw1fmdvz5sahq14qljxf15ydm-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/8ay25mcmw1fmdvz5sahq14qljxf15ydm-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh -"
/nix/store/8ay25mcmw1fmdvz5sahq14qljxf15ydm-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/8ay25mcmw1fmdvz5sahq14qljxf15ydm-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/8ay25mcmw1fmdvz5sahq14qljxf15ydm-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
running install tests
Vagrant smoke check passed
/nix/store/8ay25mcmw1fmdvz5sahq14qljxf15ydm-vagrant-2.1.2
```
