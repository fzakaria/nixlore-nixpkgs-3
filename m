From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplab: 0.1.0 -> 0.3.0
Date: Tue, 27 Feb 2018 03:32:26 +0000
Message-ID: <35730.c368735912@nixpkgs.nixlore.dev>
In-Reply-To: <35730@nixpkgs.nixlore.dev>
References: <35730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35730#issuecomment-368735912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35730&attempt_id=463423f5-832f-4a1d-ae25-d5a24443ef6f)

Partial log (click to expand)
```
/private/tmp/nix-build-httplab-0.3.0.drv-0/go /private/tmp/nix-build-httplab-0.3.0.drv-0
/private/tmp/nix-build-httplab-0.3.0.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kj5nf3pqc9gnlijc66ah3wdckfaahvpr-httplab-0.3.0-bin/bin
patching script interpreter paths in /nix/store/kj5nf3pqc9gnlijc66ah3wdckfaahvpr-httplab-0.3.0-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dmax37ax6ci16g0d2hji6565m1k7vr38-httplab-0.3.0
/nix/store/dmax37ax6ci16g0d2hji6565m1k7vr38-httplab-0.3.0/share/go/src/github.com/gchaincl/httplab/contrib/stunnel/makecert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/kj5nf3pqc9gnlijc66ah3wdckfaahvpr-httplab-0.3.0-bin
```
