From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.6.1 -> 5.6.2
Date: Wed, 28 Feb 2018 04:32:49 +0000
Message-ID: <36036.c369118511@nixpkgs.nixlore.dev>
In-Reply-To: <36036@nixpkgs.nixlore.dev>
References: <36036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36036#issuecomment-369118511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36036&attempt_id=bcd52b1c-3b72-4215-a719-49042d0726c4)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-strongswan-5.6.2.drv-0/strongswan-5.6.2'
post-installation fixup
gzipping man pages under /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/lib  /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/libexec  /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/bin  /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/sbin 
patching script interpreter paths in /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2
/nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-strongswan-5.6.2.drv-0 in /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2...
moving /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/sbin/* to /nix/store/jd04xpik9zwmy39nh0axfss0m4hmw8yv-strongswan-5.6.2/bin
```
