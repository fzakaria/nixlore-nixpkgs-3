From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: add missing meta.platforms
Date: Thu, 20 Sep 2018 10:56:23 +0000
Message-ID: <46953.c423139868@nixpkgs.nixlore.dev>
In-Reply-To: <46953@nixpkgs.nixlore.dev>
References: <46953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46953#issuecomment-423139868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46953&attempt_id=908b0cf5-4127-46a9-82a6-cc529c8d9283)

Attempted: gitlab

Partial log (click to expand)
```
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0/share/gitlab/bin/parallel-rsync-repos: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0/share/gitlab/bin/mail_room: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0/share/gitlab/bin/daemon_with_pidfile: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/yz441arw05zkax4gnprkyrklikyya3p0-wrapped-ruby-gitlab-env-10.8.0/bin/ruby"
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0/share/gitlab/bin/check: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0/share/gitlab/bin/changelog: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/yz441arw05zkax4gnprkyrklikyya3p0-wrapped-ruby-gitlab-env-10.8.0/bin/ruby"
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0/share/gitlab/bin/bundle: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/yz441arw05zkax4gnprkyrklikyya3p0-wrapped-ruby-gitlab-env-10.8.0/bin/ruby"
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0/share/gitlab/bin/background_jobs: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0/share/gitlab/Rakefile: interpreter directive changed from "/usr/bin/env rake" to "/nix/store/rf8hwvs1f6l354j1s3fc1f91jmysd7xz-gitlab-env-10.8.0/bin/rake"
checking for references to /build in /nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0...
/nix/store/sdm3cgm0yg9mzizfpp0w75y4n6n3cgn6-gitlab-10.8.0
```
