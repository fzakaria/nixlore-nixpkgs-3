From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 11.3.4 -> 11.4.0 (plus related)
Date: Tue, 23 Oct 2018 10:59:16 +0000
Message-ID: <48870.c432200418@nixpkgs.nixlore.dev>
In-Reply-To: <48870@nixpkgs.nixlore.dev>
References: <48870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48870#issuecomment-432200418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48870&attempt_id=c4172111-5819-44bd-827c-80f25f4a8b64)

Attempted: gitaly, gitlab, gitlab-runner, gitlab-workhorse

Partial log (click to expand)
```
/nix/store/qbvjbiirw06rz2vrxdg4yqi8jdxwc7hi-gitlab-11.4.0/share/gitlab/scripts/prune-old-flaky-specs: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/bd9zcpcq7drdfjnp9asanzg6xixzp24g-wrapped-ruby-gitlab-env-11.4.0/bin/ruby"
/nix/store/qbvjbiirw06rz2vrxdg4yqi8jdxwc7hi-gitlab-11.4.0/share/gitlab/scripts/trigger-build: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/bd9zcpcq7drdfjnp9asanzg6xixzp24g-wrapped-ruby-gitlab-env-11.4.0/bin/ruby"
/nix/store/qbvjbiirw06rz2vrxdg4yqi8jdxwc7hi-gitlab-11.4.0/share/gitlab/scripts/merge-simplecov: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/bd9zcpcq7drdfjnp9asanzg6xixzp24g-wrapped-ruby-gitlab-env-11.4.0/bin/ruby"
/nix/store/qbvjbiirw06rz2vrxdg4yqi8jdxwc7hi-gitlab-11.4.0/share/gitlab/scripts/static-analysis: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/bd9zcpcq7drdfjnp9asanzg6xixzp24g-wrapped-ruby-gitlab-env-11.4.0/bin/ruby"
/nix/store/qbvjbiirw06rz2vrxdg4yqi8jdxwc7hi-gitlab-11.4.0/share/gitlab/scripts/lint-doc.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qbvjbiirw06rz2vrxdg4yqi8jdxwc7hi-gitlab-11.4.0...
/nix/store/3bjn8g4jsp5kkvnjp1kd58x1vlbxf763-gitaly-0.125.1-bin
/nix/store/qbvjbiirw06rz2vrxdg4yqi8jdxwc7hi-gitlab-11.4.0
/nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin
/nix/store/197k1w3llfyxv7y4w2a2p4bl840yn53r-gitlab-workhorse-7.0.0
```
