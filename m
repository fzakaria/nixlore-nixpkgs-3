From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: fix smtp setting
Date: Wed, 14 Nov 2018 18:15:34 +0000
Message-ID: <50356.c438763451@nixpkgs.nixlore.dev>
In-Reply-To: <50356@nixpkgs.nixlore.dev>
References: <50356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50356#issuecomment-438763451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50356&attempt_id=cf78dce5-743d-453e-8dbe-eb66c5f8a075)

Attempted: gitlab

Partial log (click to expand)
```
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4/share/gitlab/bin/parallel-rsync-repos: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4/share/gitlab/bin/mail_room: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4/share/gitlab/bin/daemon_with_pidfile: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/53n9axmp5h00zqhb7a88y2wkmk1jdwh5-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4/share/gitlab/bin/check: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4/share/gitlab/bin/changelog: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/53n9axmp5h00zqhb7a88y2wkmk1jdwh5-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4/share/gitlab/bin/bundle: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/53n9axmp5h00zqhb7a88y2wkmk1jdwh5-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4/share/gitlab/bin/background_jobs: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4/share/gitlab/Rakefile: interpreter directive changed from "/usr/bin/env rake" to "/nix/store/955vcqyhnd1dp7s8cj5szy73w0cxzipv-gitlab-env-11.4.4/bin/rake"
checking for references to /build in /nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4...
/nix/store/8inpzli40myq31khb8dpd65qap8wmaf7-gitlab-11.4.4
```
