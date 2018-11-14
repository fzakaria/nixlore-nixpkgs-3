From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm-unstable: init at 2018-03-31
Date: Wed, 14 Nov 2018 11:14:50 +0000
Message-ID: <49770.c438627198@nixpkgs.nixlore.dev>
In-Reply-To: <49770@nixpkgs.nixlore.dev>
References: <49770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49770#issuecomment-438627198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49770&attempt_id=cb724881-5ac7-4cb3-81fa-a48d2cd79d2c)

Attempted: dvtm

Partial log (click to expand)
```
shrinking /nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master/bin/dvtm-editor
shrinking /nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master/bin/dvtm
gzipping man pages under /nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master/bin
patching script interpreter paths in /nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master
/nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master/bin/dvtm-pager: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master/bin/dvtm-status: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master...
/nix/store/sv2fy18478wf56vzvyq6c20cjqpx5k1j-dvtm-master
```
