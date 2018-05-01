From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gron: 0.5.1 -> 0.5.2
Date: Tue, 01 May 2018 09:25:24 +0000
Message-ID: <39803.c385633078@nixpkgs.nixlore.dev>
In-Reply-To: <39803@nixpkgs.nixlore.dev>
References: <39803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39803#issuecomment-385633078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39803&attempt_id=99c27b45-00e6-4a8d-a54a-dd0a7ee36186)

Attempted: gron

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qxa37h3sfp0zjqybb7ysjvxbgwlfyr7c-gron-0.5.2
/nix/store/qxa37h3sfp0zjqybb7ysjvxbgwlfyr7c-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/precommit: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qxa37h3sfp0zjqybb7ysjvxbgwlfyr7c-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/test: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qxa37h3sfp0zjqybb7ysjvxbgwlfyr7c-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/example: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qxa37h3sfp0zjqybb7ysjvxbgwlfyr7c-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/release: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/qxa37h3sfp0zjqybb7ysjvxbgwlfyr7c-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/lint: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qxa37h3sfp0zjqybb7ysjvxbgwlfyr7c-gron-0.5.2/share/go/src/github.com/tomnomnom/gron/script/profile: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/qxa37h3sfp0zjqybb7ysjvxbgwlfyr7c-gron-0.5.2...
/nix/store/rm0xsv327rkkjdzfmsxqw5zzxli8rhzs-gron-0.5.2-bin
```
