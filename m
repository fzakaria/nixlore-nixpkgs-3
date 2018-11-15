From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.16.4 -> 1.17.1
Date: Thu, 15 Nov 2018 19:33:40 +0000
Message-ID: <50416.c439162833@nixpkgs.nixlore.dev>
In-Reply-To: <50416@nixpkgs.nixlore.dev>
References: <50416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50416#issuecomment-439162833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50416&attempt_id=990746db-b10b-4477-b0e7-556c2bf746d7)

Attempted: gitlab

Partial log (click to expand)
```
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4/share/gitlab/scripts/gitaly-test-build: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/4jx90qc55n0ghglf9vm05qmg2smpjagj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4/share/gitlab/scripts/rails5-gemfile-lock-check: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4/share/gitlab/scripts/trigger-build: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/4jx90qc55n0ghglf9vm05qmg2smpjagj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4/share/gitlab/scripts/lint-rugged: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/4jx90qc55n0ghglf9vm05qmg2smpjagj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4/share/gitlab/scripts/detect-new-flaky-examples: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/4jx90qc55n0ghglf9vm05qmg2smpjagj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4/share/gitlab/scripts/lint-changelog-yaml: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/4jx90qc55n0ghglf9vm05qmg2smpjagj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4/share/gitlab/scripts/lint-doc.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4/share/gitlab/scripts/sync-reports: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/4jx90qc55n0ghglf9vm05qmg2smpjagj-wrapped-ruby-gitlab-env-11.4.4/bin/ruby"
checking for references to /build in /nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4...
/nix/store/2fqklfmb4n7fnzbrajpbjivpq1hwq9vb-gitlab-11.4.4
```
