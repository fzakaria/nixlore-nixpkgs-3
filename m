From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Clean up Gemfile
Date: Tue, 25 Sep 2018 07:33:45 +0000
Message-ID: <47310.c424237586@nixpkgs.nixlore.dev>
In-Reply-To: <47310@nixpkgs.nixlore.dev>
References: <47310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47310#issuecomment-424237586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47310&attempt_id=9bfe9f0a-b272-42a4-8cc9-d45e675e08b1)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/3cla8xry1mwg8q1hyvygzi2iy44ryj4y-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/42lf7caji1bykgrzmf22a58sqyb9knjj-ruby-2.5.1/bin/ruby"
/nix/store/3cla8xry1mwg8q1hyvygzi2iy44ryj4y-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/42lf7caji1bykgrzmf22a58sqyb9knjj-ruby-2.5.1/bin/ruby"
/nix/store/3cla8xry1mwg8q1hyvygzi2iy44ryj4y-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/3cla8xry1mwg8q1hyvygzi2iy44ryj4y-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/3cla8xry1mwg8q1hyvygzi2iy44ryj4y-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/3cla8xry1mwg8q1hyvygzi2iy44ryj4y-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3cla8xry1mwg8q1hyvygzi2iy44ryj4y-vagrant-2.1.2...
running install tests
Vagrant smoke check passed
/nix/store/3cla8xry1mwg8q1hyvygzi2iy44ryj4y-vagrant-2.1.2
```
