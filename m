From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.4 -> 2.1.1
Date: Mon, 21 May 2018 20:09:42 +0000
Message-ID: <40888.c390767501@nixpkgs.nixlore.dev>
In-Reply-To: <40888@nixpkgs.nixlore.dev>
References: <40888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40888#issuecomment-390767501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40888&attempt_id=cf7e9df5-1896-4432-b759-31ca0f16b4ce)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/qyhx5b117h6yzvk7a8dlp8z7jrf5hvwd-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/169rsknriyc5jml82c2wjsgizyffxa8y-ruby-2.4.4/bin/ruby"
/nix/store/qyhx5b117h6yzvk7a8dlp8z7jrf5hvwd-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/169rsknriyc5jml82c2wjsgizyffxa8y-ruby-2.4.4/bin/ruby"
/nix/store/qyhx5b117h6yzvk7a8dlp8z7jrf5hvwd-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/bash"
/nix/store/qyhx5b117h6yzvk7a8dlp8z7jrf5hvwd-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/bash"
/nix/store/qyhx5b117h6yzvk7a8dlp8z7jrf5hvwd-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/bash"
/nix/store/qyhx5b117h6yzvk7a8dlp8z7jrf5hvwd-vagrant-2.1.1/lib/ruby/gems/2.4.0/gems/vagrant-2.1.1/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qyhx5b117h6yzvk7a8dlp8z7jrf5hvwd-vagrant-2.1.1...
running install tests
Vagrant smoke check passed
/nix/store/qyhx5b117h6yzvk7a8dlp8z7jrf5hvwd-vagrant-2.1.1
```
