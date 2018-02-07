From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Squid fix CVE-2018-1000024 & CVE-2018-1000027
Date: Wed, 07 Feb 2018 11:07:13 +0000
Message-ID: <34581.c363735729@nixpkgs.nixlore.dev>
In-Reply-To: <34581@nixpkgs.nixlore.dev>
References: <34581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34581#issuecomment-363735729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34581&attempt_id=none)

Partial log (click to expand)
```
shrinking /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/libexec/unlinkd
shrinking /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/libexec/ext_file_userip_acl
gzipping man pages under /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/libexec  /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/bin  /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/sbin 
patching script interpreter paths in /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23
/nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/libexec/basic_smb_auth.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/libexec/url_fake_rewrite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-squid-4.0.23.drv-0 in /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23...
moving /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/sbin/* to /nix/store/7pdfkxabvrzaaynblrky9vp1sxy0nqv5-squid-4.0.23/bin
```
