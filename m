From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Sat, 06 Oct 2018 00:27:08 +0000
Message-ID: <47948.c427531241@nixpkgs.nixlore.dev>
In-Reply-To: <47948@nixpkgs.nixlore.dev>
References: <47948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47948#issuecomment-427531241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47948&attempt_id=c1f39349-b1b2-4422-9de6-2821389c976f)

Attempted: ghostscript

Partial log (click to expand)
```
/nix/store/918jfwp3lgzi2lp81akqhflpn3vm1bmh-ghostscript-9.25/bin/unix-lpr.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/918jfwp3lgzi2lp81akqhflpn3vm1bmh-ghostscript-9.25/bin/pdf2ps: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/918jfwp3lgzi2lp81akqhflpn3vm1bmh-ghostscript-9.25/bin/eps2eps: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/918jfwp3lgzi2lp81akqhflpn3vm1bmh-ghostscript-9.25/bin/lprsetup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/ch81asrvdqayx49y6dry09wam4h4jr43-ghostscript-9.25-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ch81asrvdqayx49y6dry09wam4h4jr43-ghostscript-9.25-man
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8k6ql1wxyxxb8ykkrmp4x7k69zl64sn1-ghostscript-9.25-doc
/nix/store/918jfwp3lgzi2lp81akqhflpn3vm1bmh-ghostscript-9.25
```
