From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journalbeat: 5.6.0 -> 5.6.8
Date: Tue, 20 Mar 2018 19:53:08 +0000
Message-ID: <37471.c374734481@nixpkgs.nixlore.dev>
In-Reply-To: <37471@nixpkgs.nixlore.dev>
References: <37471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37471#issuecomment-374734481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37471&attempt_id=06021c17-85c3-4817-93a9-9c4c10824673)

Attempted: journalbeat

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1nla92d3w0vf56n5plaism0jsi8bibwl-journalbeat-5.6.8-bin/bin
patching script interpreter paths in /nix/store/1nla92d3w0vf56n5plaism0jsi8bibwl-journalbeat-5.6.8-bin
checking for references to /build in /nix/store/1nla92d3w0vf56n5plaism0jsi8bibwl-journalbeat-5.6.8-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/x89xn2k3xvqj5k1338anzginynfl24gs-journalbeat-5.6.8
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/x89xn2k3xvqj5k1338anzginynfl24gs-journalbeat-5.6.8
/nix/store/x89xn2k3xvqj5k1338anzginynfl24gs-journalbeat-5.6.8/share/go/src/github.com/mheese/journalbeat/vendor/github.com/rcrowley/go-metrics/validate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/x89xn2k3xvqj5k1338anzginynfl24gs-journalbeat-5.6.8...
/nix/store/1nla92d3w0vf56n5plaism0jsi8bibwl-journalbeat-5.6.8-bin
```
