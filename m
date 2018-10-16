From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.7 -> 3.7.1
Date: Tue, 16 Oct 2018 04:28:46 +0000
Message-ID: <48508.c430096852@nixpkgs.nixlore.dev>
In-Reply-To: <48508@nixpkgs.nixlore.dev>
References: <48508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48508#issuecomment-430096852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48508&attempt_id=cdf1c31f-5456-486e-a5f4-c7f58bf20c36)

Attempted: googler

Partial log (click to expand)
```
install -m644 googler.1.gz /nix/store/4szi8j0hi02vncgr350yvr35dmm20yjj-googler-3.7.1/share/man/man1
install -m644 README.md /nix/store/4szi8j0hi02vncgr350yvr35dmm20yjj-googler-3.7.1/share/doc/googler
rm -f googler.1.gz
post-installation fixup
gzipping man pages under /nix/store/4szi8j0hi02vncgr350yvr35dmm20yjj-googler-3.7.1/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4szi8j0hi02vncgr350yvr35dmm20yjj-googler-3.7.1/bin
patching script interpreter paths in /nix/store/4szi8j0hi02vncgr350yvr35dmm20yjj-googler-3.7.1
/nix/store/4szi8j0hi02vncgr350yvr35dmm20yjj-googler-3.7.1/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8rw1vq2k50g7jgniskzs51qjb47w8nhz-python3-3.6.6/bin/python3"
/nix/store/4szi8j0hi02vncgr350yvr35dmm20yjj-googler-3.7.1
```
