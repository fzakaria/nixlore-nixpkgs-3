From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thttpd: 2.28 -> 2.29
Date: Tue, 29 May 2018 23:52:12 +0000
Message-ID: <41233.c392985199@nixpkgs.nixlore.dev>
In-Reply-To: <41233@nixpkgs.nixlore.dev>
References: <41233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41233#issuecomment-392985199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41233&attempt_id=cdd7cd36-226c-48d0-abdf-0485f78c5fea)

Attempted: thttpd

Partial log (click to expand)
```
shrinking /nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29/sbin/makeweb
shrinking /nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29/sbin/thttpd
gzipping man pages under /nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29/sbin
patching script interpreter paths in /nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29
/nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29/sbin/syslogtocern: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29...
moving /nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29/sbin/* to /nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29/bin
/nix/store/67rvwsy6c6nllmqg84gqgs8g2hwn4rjn-thttpd-2.29
```
