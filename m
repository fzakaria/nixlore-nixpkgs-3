From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks: init at 2018-05-16
Date: Wed, 16 May 2018 18:54:57 +0000
Message-ID: <40510.c389627960@nixpkgs.nixlore.dev>
In-Reply-To: <40510@nixpkgs.nixlore.dev>
References: <40510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40510#issuecomment-389627960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40510&attempt_id=f4c3d2c5-670f-4194-920f-037131cd3a8f)

Attempted: gomuks

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/csmj23r46w1mhxvrkdrgx8f6s016la6c-gomuks-2018-05-16
/nix/store/csmj23r46w1mhxvrkdrgx8f6s016la6c-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/coverage: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/csmj23r46w1mhxvrkdrgx8f6s016la6c-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/build: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/csmj23r46w1mhxvrkdrgx8f6s016la6c-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/ci: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/csmj23r46w1mhxvrkdrgx8f6s016la6c-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/package: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/csmj23r46w1mhxvrkdrgx8f6s016la6c-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/lint: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/csmj23r46w1mhxvrkdrgx8f6s016la6c-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/vendor/maunium.net/go/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/csmj23r46w1mhxvrkdrgx8f6s016la6c-gomuks-2018-05-16...
/nix/store/x68lsa3mxyi905ga4kajg1br6fc2jnrn-gomuks-2018-05-16-bin
```
