From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Fri, 05 Oct 2018 16:41:34 +0000
Message-ID: <47519.c427427313@nixpkgs.nixlore.dev>
In-Reply-To: <47519@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#issuecomment-427427313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47519&attempt_id=c07b3b63-1de2-4c00-b189-0ffa1e5050e5)

Attempted: vagrant

Partial log (click to expand)
```
/nix/store/hg14mj04p7rgv40fzxy4milkzbxhni24-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/bin/vagrant.orig: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wyqsn3wf4r7kf3z4s4fri831r2bgsxyp-ruby-2.5.1/bin/ruby"
/nix/store/hg14mj04p7rgv40fzxy4milkzbxhni24-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/bin/vagrant: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wyqsn3wf4r7kf3z4s4fri831r2bgsxyp-ruby-2.5.1/bin/ruby"
/nix/store/hg14mj04p7rgv40fzxy4milkzbxhni24-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/.runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/hg14mj04p7rgv40fzxy4milkzbxhni24-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/scripts/website_push_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/hg14mj04p7rgv40fzxy4milkzbxhni24-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/scripts/website_push_www.sh: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/hg14mj04p7rgv40fzxy4milkzbxhni24-vagrant-2.1.2/lib/ruby/gems/2.5.0/gems/vagrant-2.1.2/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hg14mj04p7rgv40fzxy4milkzbxhni24-vagrant-2.1.2...
running install tests
Vagrant smoke check passed
/nix/store/hg14mj04p7rgv40fzxy4milkzbxhni24-vagrant-2.1.2
```
