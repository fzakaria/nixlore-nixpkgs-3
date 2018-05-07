From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: 1.6.6 -> 1.7.0
Date: Mon, 07 May 2018 03:03:28 +0000
Message-ID: <40055.c386944833@nixpkgs.nixlore.dev>
In-Reply-To: <40055@nixpkgs.nixlore.dev>
References: <40055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40055#issuecomment-386944833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40055&attempt_id=3b84ca31-f0cc-4c0a-be35-463ab01c794b)

Attempted: znc

Partial log (click to expand)
```

 If you need help with using ZNC, please visit our wiki at:
   https://znc.in
post-installation fixup
gzipping man pages under /nix/store/10f1g0p7hwzma50xqc3fnkrs0fmf2as2-znc-1.7.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/10f1g0p7hwzma50xqc3fnkrs0fmf2as2-znc-1.7.0/lib  /nix/store/10f1g0p7hwzma50xqc3fnkrs0fmf2as2-znc-1.7.0/bin
patching script interpreter paths in /nix/store/10f1g0p7hwzma50xqc3fnkrs0fmf2as2-znc-1.7.0
/nix/store/10f1g0p7hwzma50xqc3fnkrs0fmf2as2-znc-1.7.0/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/10f1g0p7hwzma50xqc3fnkrs0fmf2as2-znc-1.7.0
```
