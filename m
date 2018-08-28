From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: mark bundler as system plugin
Date: Tue, 28 Aug 2018 06:19:57 +0000
Message-ID: <45693.c416464707@nixpkgs.nixlore.dev>
In-Reply-To: <45693@nixpkgs.nixlore.dev>
References: <45693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45693#issuecomment-416464707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45693&attempt_id=77da3088-ebd6-497c-8af5-e8a504a962af)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/807qag0smkwvb6944cac2dni5dpmbjkr-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/xkzj19d9rlapr9d6kf8igw8303qp2wfp-ruby-2.4.4/bin/ruby"
/nix/store/807qag0smkwvb6944cac2dni5dpmbjkr-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/xkzj19d9rlapr9d6kf8igw8303qp2wfp-ruby-2.4.4/bin/ruby"
/nix/store/807qag0smkwvb6944cac2dni5dpmbjkr-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/807qag0smkwvb6944cac2dni5dpmbjkr-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/807qag0smkwvb6944cac2dni5dpmbjkr-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/807qag0smkwvb6944cac2dni5dpmbjkr-vagrant-2.1.2/lib/ruby/gems/2.4.0/gems/vagrant-2.1.2/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/807qag0smkwvb6944cac2dni5dpmbjkr-vagrant-2.1.2...
running install tests
Vagrant smoke check passed
/nix/store/807qag0smkwvb6944cac2dni5dpmbjkr-vagrant-2.1.2
```
