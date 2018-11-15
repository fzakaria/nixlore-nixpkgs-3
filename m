From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.16.4 -> 1.17.1
Date: Thu, 15 Nov 2018 19:32:39 +0000
Message-ID: <50416.c439162546@nixpkgs.nixlore.dev>
In-Reply-To: <50416@nixpkgs.nixlore.dev>
References: <50416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50416#issuecomment-439162546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50416&attempt_id=0b1b4691-9918-4349-9230-eb862dcc6d20)

Attempted: gitlab

Partial log (click to expand)
```
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4/share/gitlab/bin/parallel-rsync-repos: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4/share/gitlab/bin/mail_room: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4/share/gitlab/bin/daemon_with_pidfile: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ab7nsi1dkgj4gr829mzz1dvgi4xwg5lj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4/share/gitlab/bin/check: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4/share/gitlab/bin/changelog: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ab7nsi1dkgj4gr829mzz1dvgi4xwg5lj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4/share/gitlab/bin/bundle: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ab7nsi1dkgj4gr829mzz1dvgi4xwg5lj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4/share/gitlab/bin/background_jobs: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4/share/gitlab/Rakefile: interpreter directive changed from "/usr/bin/env rake" to "/nix/store/26fkb0kgjmbxc12lziimrbfqak433lkx-gitlab-env-11.4.4/bin/rake"
checking for references to /build in /nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4...
/nix/store/19dpmdhmlap5pp7ygs6222vg0sp0awiq-gitlab-11.4.4
```
