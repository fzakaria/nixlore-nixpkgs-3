From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 11.4.0 -> 11.4.3
Date: Mon, 29 Oct 2018 19:27:14 +0000
Message-ID: <49418.c434046747@nixpkgs.nixlore.dev>
In-Reply-To: <49418@nixpkgs.nixlore.dev>
References: <49418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49418#issuecomment-434046747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49418&attempt_id=5619eeba-5cdc-4796-bbd9-a8b6f5e12f70)

Attempted: gitlab

Partial log (click to expand)
```
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3/share/gitlab/scripts/trigger-build-docs: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wbjkvf125vjaakixqqzm049bbv748vna-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3/share/gitlab/scripts/rails5-gemfile-lock-check: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3/share/gitlab/scripts/gitaly-test-spawn: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wbjkvf125vjaakixqqzm049bbv748vna-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3/share/gitlab/scripts/prune-old-flaky-specs: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wbjkvf125vjaakixqqzm049bbv748vna-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3/share/gitlab/scripts/trigger-build: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wbjkvf125vjaakixqqzm049bbv748vna-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3/share/gitlab/scripts/merge-simplecov: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wbjkvf125vjaakixqqzm049bbv748vna-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3/share/gitlab/scripts/static-analysis: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wbjkvf125vjaakixqqzm049bbv748vna-wrapped-ruby-gitlab-env-11.4.3/bin/ruby"
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3/share/gitlab/scripts/lint-doc.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3...
/nix/store/7350cx0c5vbsc1abkrvzbh0myi3yxdd9-gitlab-11.4.3
```
