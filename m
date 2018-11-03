From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] gitlab fixes
Date: Sat, 03 Nov 2018 11:56:21 +0000
Message-ID: <49682.c435582144@nixpkgs.nixlore.dev>
In-Reply-To: <49682@nixpkgs.nixlore.dev>
References: <49682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49682#issuecomment-435582144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49682&attempt_id=a0ee3d27-7608-4e63-a1fe-3cd63566411a)

Attempted: gitlab

Partial log (click to expand)
```
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4/share/gitlab/bin/rspec-stackprof: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7s2672l5lzqp3nncgxgp681al19c2wla-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4/share/gitlab/bin/secpick: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7s2672l5lzqp3nncgxgp681al19c2wla-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4/share/gitlab/bin/parallel-rsync-repos: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4/share/gitlab/bin/rails: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7s2672l5lzqp3nncgxgp681al19c2wla-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4/share/gitlab/bin/background_jobs: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4/share/gitlab/bin/web: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4/share/gitlab/bin/storage_check: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7s2672l5lzqp3nncgxgp681al19c2wla-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4/share/gitlab/bin/changelog: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7s2672l5lzqp3nncgxgp681al19c2wla-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
checking for references to /build in /nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4...
/nix/store/zwvhznm00f6gx671zmsym18dx4nhmpf4-gitlab-11.4.4
```
