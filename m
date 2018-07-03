From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.6.3 -> 5.7.0dr4
Date: Tue, 03 Jul 2018 22:53:51 +0000
Message-ID: <42955.c402314420@nixpkgs.nixlore.dev>
In-Reply-To: <42955@nixpkgs.nixlore.dev>
References: <42955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42955#issuecomment-402314420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42955&attempt_id=95420c4b-9b68-49bb-919e-146646045164)

Attempted: strongswan

Partial log (click to expand)
```
make[1]: Leaving directory '/build/strongswan-5.7.0dr4'
post-installation fixup
gzipping man pages under /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/lib  /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/libexec  /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/bin  /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/sbin
patching script interpreter paths in /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4
/nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4...
moving /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/sbin/* to /nix/store/52jdz7hryg6c456kaclq6h0qnl9sa6q1-strongswan-5.7.0dr4/bin
```
