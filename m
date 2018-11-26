From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Mon, 26 Nov 2018 19:21:04 +0000
Message-ID: <51072.c441763281@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-441763281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=87442731-2059-40ce-9d10-8f798fc5ad38)

Attempted: gitaly, gitlab, gitlab-shell, gitlab-workhorse

Partial log (click to expand)
```
/nix/store/qlvvqfjb62v9vlzfa0cx7gm42z1wph2q-gitlab-11.5.0/share/gitlab/scripts/detect-new-flaky-examples: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/g57lz7rgcijjhhk4i4zm7ykidlijdprj-wrapped-ruby-gitlab-env-11.5.0/bin/ruby"
/nix/store/qlvvqfjb62v9vlzfa0cx7gm42z1wph2q-gitlab-11.5.0/share/gitlab/scripts/build_assets_image: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/qlvvqfjb62v9vlzfa0cx7gm42z1wph2q-gitlab-11.5.0/share/gitlab/qa/bin/test: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/qlvvqfjb62v9vlzfa0cx7gm42z1wph2q-gitlab-11.5.0/share/gitlab/qa/bin/qa: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/g57lz7rgcijjhhk4i4zm7ykidlijdprj-wrapped-ruby-gitlab-env-11.5.0/bin/ruby"
/nix/store/qlvvqfjb62v9vlzfa0cx7gm42z1wph2q-gitlab-11.5.0/share/gitlab/plugins/examples/save_to_file.rb: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/g57lz7rgcijjhhk4i4zm7ykidlijdprj-wrapped-ruby-gitlab-env-11.5.0/bin/ruby"
checking for references to /build in /nix/store/qlvvqfjb62v9vlzfa0cx7gm42z1wph2q-gitlab-11.5.0...
/nix/store/r3sdrnjqznx9x3n70kaai95n8ki7gn7c-gitaly-0.129.0-bin
/nix/store/qlvvqfjb62v9vlzfa0cx7gm42z1wph2q-gitlab-11.5.0
/nix/store/cw1dbadvsf2lhgk1nd0bn9xix8fahcxq-gitlab-shell-8.4.1
/nix/store/fk09ak1g7s0dj5n5h1wygd3yyajp2ga5-gitlab-workhorse-7.1.0
```
