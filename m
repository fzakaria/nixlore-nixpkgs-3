From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 11.4.0 -> 11.4.3
Date: Mon, 29 Oct 2018 19:09:45 +0000
Message-ID: <49418.c434041093@nixpkgs.nixlore.dev>
In-Reply-To: <49418@nixpkgs.nixlore.dev>
References: <49418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49418#issuecomment-434041093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49418&attempt_id=9d41e941-76ae-4efe-8e0f-0a0e587a453b)

Attempted: gitlab

Partial log (click to expand)
```
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3/share/gitlab/bin/parallel-rsync-repos: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3/share/gitlab/bin/mail_room: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3/share/gitlab/bin/daemon_with_pidfile: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/2jfrm93kaqs7w3w5sd3qw2cx5izkavdg-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3/share/gitlab/bin/check: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3/share/gitlab/bin/changelog: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/2jfrm93kaqs7w3w5sd3qw2cx5izkavdg-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3/share/gitlab/bin/bundle: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/2jfrm93kaqs7w3w5sd3qw2cx5izkavdg-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3/share/gitlab/bin/background_jobs: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3/share/gitlab/Rakefile: interpreter directive changed from "/usr/bin/env rake" to "/nix/store/ygxq0ym9vf6cyvlvkkg109zwgzimm586-gitlab-env-11.4.3/bin/rake"
checking for references to /build in /nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3...
/nix/store/vr8ik2ng09y5wka3vjhc9wm89bgyfjlr-gitlab-11.4.3
```
