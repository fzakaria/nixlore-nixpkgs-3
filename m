From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.1 -> 2.0.2
Date: Wed, 28 Feb 2018 05:02:18 +0000
Message-ID: <36081.c369122442@nixpkgs.nixlore.dev>
In-Reply-To: <36081@nixpkgs.nixlore.dev>
References: <36081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36081#issuecomment-369122442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36081&attempt_id=c7f8172c-f157-4f47-af4a-7600b5111885)

Partial log (click to expand)
```
post-installation fixup
patching script interpreter paths in /nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2
/nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/x67rsi7x2hhj9jx7yji0w2jfxjrksjl3-ruby-2.4.3/bin/ruby"
/nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/plugins/provisioners/salt/bootstrap-salt.sh: interpreter directive changed from "/bin/sh -" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -"
/nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/296jih1nvpyq8hnp14mvpiqjl5la89bl-vagrant-2.0.2
```
