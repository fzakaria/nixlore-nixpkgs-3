From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.7 -> 3.8
Date: Tue, 20 Mar 2018 06:41:37 +0000
Message-ID: <37413.c374492310@nixpkgs.nixlore.dev>
In-Reply-To: <37413@nixpkgs.nixlore.dev>
References: <37413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37413#issuecomment-374492310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37413&attempt_id=0d99247b-ebda-4868-baec-de4756368a3d)

Attempted: criu

Partial log (click to expand)
```
shrinking /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/lib/libcriu.so.1.0
shrinking /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/lib/libcompel.so.1.0
gzipping man pages under /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/lib  /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/libexec  /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/bin  /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/sbin
patching script interpreter paths in /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8
/nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/libexec/criu/scripts/systemd-autofs-restart.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8...
moving /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/sbin/* to /nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8/bin
/nix/store/rhcppqwmdlwak4ifncamjiqqybwlhvcj-criu-3.8
```
