From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journalbeat: 5.6.0 -> 5.6.8
Date: Tue, 20 Mar 2018 19:52:55 +0000
Message-ID: <37471.c374734410@nixpkgs.nixlore.dev>
In-Reply-To: <37471@nixpkgs.nixlore.dev>
References: <37471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37471#issuecomment-374734410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37471&attempt_id=a4d7adc5-3ed0-4e1e-a275-88f7f445512b)

Attempted: journalbeat

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p6jpqc2cjqm3ggv3rfb0wdvhxwhai74h-journalbeat-5.6.8-bin/bin
patching script interpreter paths in /nix/store/p6jpqc2cjqm3ggv3rfb0wdvhxwhai74h-journalbeat-5.6.8-bin
checking for references to /build in /nix/store/p6jpqc2cjqm3ggv3rfb0wdvhxwhai74h-journalbeat-5.6.8-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/fx6fi9asa9c68i34z5aap1bfmyrdm097-journalbeat-5.6.8
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/fx6fi9asa9c68i34z5aap1bfmyrdm097-journalbeat-5.6.8
/nix/store/fx6fi9asa9c68i34z5aap1bfmyrdm097-journalbeat-5.6.8/share/go/src/github.com/mheese/journalbeat/vendor/github.com/rcrowley/go-metrics/validate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/fx6fi9asa9c68i34z5aap1bfmyrdm097-journalbeat-5.6.8...
/nix/store/p6jpqc2cjqm3ggv3rfb0wdvhxwhai74h-journalbeat-5.6.8-bin
```
