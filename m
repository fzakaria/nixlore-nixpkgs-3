From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks: 2018-05-14 -> 2018-7-10
Date: Tue, 10 Jul 2018 10:18:05 +0000
Message-ID: <43277.c403773770@nixpkgs.nixlore.dev>
In-Reply-To: <43277@nixpkgs.nixlore.dev>
References: <43277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43277#issuecomment-403773770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43277&attempt_id=ea0fb45f-ebad-46b3-8c78-6c9397069c7d)

Attempted: gomuks

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1qa0chq6i9bk1zkxwhh5wcp19j592p5p-gomuks-2018-07-10-bin/bin
patching script interpreter paths in /nix/store/1qa0chq6i9bk1zkxwhh5wcp19j592p5p-gomuks-2018-07-10-bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vz8m2mw8dkas6hyixzi17cj6d8xcl6wl-gomuks-2018-07-10
/nix/store/vz8m2mw8dkas6hyixzi17cj6d8xcl6wl-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/build: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/vz8m2mw8dkas6hyixzi17cj6d8xcl6wl-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/ci: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/vz8m2mw8dkas6hyixzi17cj6d8xcl6wl-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/coverage: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/vz8m2mw8dkas6hyixzi17cj6d8xcl6wl-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/lint: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/vz8m2mw8dkas6hyixzi17cj6d8xcl6wl-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/package: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/1qa0chq6i9bk1zkxwhh5wcp19j592p5p-gomuks-2018-07-10-bin
```
