From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Mon, 09 Jul 2018 12:34:25 +0000
Message-ID: <43018.c403463357@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403463357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43018&attempt_id=2b801d02-3f79-4c95-8d23-7e337b91ee46)

Attempted: bazel-deps

Partial log (click to expand)
```
INFO: Elapsed time: 135.621s, Critical Path: 51.67s
INFO: 46 processes: 1 local, 41 processwrapper-sandbox, 4 worker.
INFO: Build completed successfully, 91 total actions
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2mi4pyzpbfm8h0ab4wchwpl9vngg091-bazel-deps-2018-05-31/bin
patching script interpreter paths in /nix/store/f2mi4pyzpbfm8h0ab4wchwpl9vngg091-bazel-deps-2018-05-31
/nix/store/f2mi4pyzpbfm8h0ab4wchwpl9vngg091-bazel-deps-2018-05-31/bin/.gen_maven_deps.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/f2mi4pyzpbfm8h0ab4wchwpl9vngg091-bazel-deps-2018-05-31
```
