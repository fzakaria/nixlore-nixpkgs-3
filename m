From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.3.0 -> 3.3.1
Date: Tue, 22 May 2018 10:07:41 +0000
Message-ID: <40912.c390936706@nixpkgs.nixlore.dev>
In-Reply-To: <40912@nixpkgs.nixlore.dev>
References: <40912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40912#issuecomment-390936706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40912&attempt_id=afde0a0a-8591-4296-9636-a35d9dd3c3ec)

Attempted: postfix

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/libexec  /nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/bin  /nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/sbin
patching script interpreter paths in /nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1
/nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1...
moving /nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/sbin/* to /nix/store/3v0zmsx5p3q1lh5fiywcxfclski1wpxs-postfix-3.3.1/bin
```
