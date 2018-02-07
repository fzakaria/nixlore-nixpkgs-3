From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Squid fix CVE-2018-1000024 & CVE-2018-1000027
Date: Wed, 07 Feb 2018 11:41:43 +0000
Message-ID: <34581.c363743758@nixpkgs.nixlore.dev>
In-Reply-To: <34581@nixpkgs.nixlore.dev>
References: <34581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34581#issuecomment-363743758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34581&attempt_id=81a2be9d-7087-4e30-affb-edbaf8a14cfb)

Partial log (click to expand)
```
gzipping man pages under /nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23/libexec  /nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23/bin  /nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23/sbin
patching script interpreter paths in /nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23
/nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23/libexec/url_fake_rewrite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23/libexec/basic_smb_auth.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23...
moving /nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23/sbin/* to /nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23/bin
/nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27
/nix/store/8a5mmbyrir343hzlfv19k4jf2qfcc4z0-squid-4.0.23
```
