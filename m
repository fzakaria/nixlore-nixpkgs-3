From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: init at 0.16.0
Date: Tue, 22 May 2018 16:36:59 +0000
Message-ID: <40814.c391057922@nixpkgs.nixlore.dev>
In-Reply-To: <40814@nixpkgs.nixlore.dev>
References: <40814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40814#issuecomment-391057922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40814&attempt_id=eaae0da2-701d-417d-8da4-ebf54569da79)

Attempted: helmfile

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh29qys6vcpy8c8yjzp19hrsjmy33rab-helmfile-0.16.0-bin/bin
patching script interpreter paths in /nix/store/xh29qys6vcpy8c8yjzp19hrsjmy33rab-helmfile-0.16.0-bin
checking for references to /build in /nix/store/xh29qys6vcpy8c8yjzp19hrsjmy33rab-helmfile-0.16.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/9irxnbq1hjahm82p75vrqwf0izhmh0s7-helmfile-0.16.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9irxnbq1hjahm82p75vrqwf0izhmh0s7-helmfile-0.16.0
/nix/store/9irxnbq1hjahm82p75vrqwf0izhmh0s7-helmfile-0.16.0/share/go/src/github.com/roboll/helmfile/test/integration/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/9irxnbq1hjahm82p75vrqwf0izhmh0s7-helmfile-0.16.0...
/nix/store/xh29qys6vcpy8c8yjzp19hrsjmy33rab-helmfile-0.16.0-bin
```
