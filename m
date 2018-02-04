From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Squid fix CVE-2018-1000024 & CVE-2018-1000027
Date: Sun, 04 Feb 2018 09:33:46 +0000
Message-ID: <34581.c362893674@nixpkgs.nixlore.dev>
In-Reply-To: <34581@nixpkgs.nixlore.dev>
References: <34581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34581#issuecomment-362893674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34581&attempt_id=4f19eb8f-ddaf-4840-9afb-e26a3b895dd6)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/libexec  /nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/bin  /nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/sbin
patching script interpreter paths in /nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27
/nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/libexec/helper-mux.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl"
/nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/libexec/cert_valid.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/qfsjbxlzzcwbv4s8f6xd7dkhz8pp3c2a-perl-5.24.3/bin/perl -w"
/nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/libexec/url_fake_rewrite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/libexec/basic_smb_auth.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27...
moving /nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/sbin/* to /nix/store/xd3ql33m1hd2n71fd06hnwnq7kqfjcyj-squid-3.5.27/bin
error: build of '/nix/store/1gpbinl1qd61k6chq1h6bmikfykilgq5-squid-4.0.23.drv' failed
```
