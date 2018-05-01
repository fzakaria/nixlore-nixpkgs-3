From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gron: 0.5.1 -> 0.5.2
Date: Tue, 01 May 2018 09:26:38 +0000
Message-ID: <39803.c385633280@nixpkgs.nixlore.dev>
In-Reply-To: <39803@nixpkgs.nixlore.dev>
References: <39803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39803#issuecomment-385633280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39803&attempt_id=a013b231-8ec3-4888-9cb4-00e3f3e1d945)

Attempted: gron

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/p6i3ndnx0qd4qwgmnm4vajhxzcmz2006-gron-0.5.2-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/73r0b0papjw112rvvhin43djbg2alys5-gron-0.5.2
/nix/store/73r0b0papjw112rvvhin43djbg2alys5-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/example: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/73r0b0papjw112rvvhin43djbg2alys5-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/lint: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/73r0b0papjw112rvvhin43djbg2alys5-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/precommit: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/73r0b0papjw112rvvhin43djbg2alys5-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/profile: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/73r0b0papjw112rvvhin43djbg2alys5-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/release: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/73r0b0papjw112rvvhin43djbg2alys5-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/test: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/p6i3ndnx0qd4qwgmnm4vajhxzcmz2006-gron-0.5.2-bin
```
