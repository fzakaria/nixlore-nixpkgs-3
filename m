From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 11.4.3 -> 11.4.4
Date: Sat, 03 Nov 2018 01:24:30 +0000
Message-ID: <49663.c435550124@nixpkgs.nixlore.dev>
In-Reply-To: <49663@nixpkgs.nixlore.dev>
References: <49663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49663#issuecomment-435550124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49663&attempt_id=f1c7b1e9-7ffe-49a3-bd85-039eb04f2ca6)

Attempted: gitlab

Partial log (click to expand)
```
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4/share/gitlab/bin/rspec-stackprof: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/nbaqxqngzm4gs76fl2nxf7yr8hnalc15-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4/share/gitlab/bin/secpick: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/nbaqxqngzm4gs76fl2nxf7yr8hnalc15-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4/share/gitlab/bin/parallel-rsync-repos: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4/share/gitlab/bin/rails: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/nbaqxqngzm4gs76fl2nxf7yr8hnalc15-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4/share/gitlab/bin/background_jobs: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4/share/gitlab/bin/web: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4/share/gitlab/bin/storage_check: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/nbaqxqngzm4gs76fl2nxf7yr8hnalc15-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4/share/gitlab/bin/changelog: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/nbaqxqngzm4gs76fl2nxf7yr8hnalc15-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
checking for references to /build in /nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4...
/nix/store/376jga8aihx2p3cv9q3fn5wdvz9zisqf-gitlab-11.4.4
```
