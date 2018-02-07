From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] squid: fix CVE-2018-1000024 & CVE-2018-1000027
Date: Wed, 07 Feb 2018 11:42:42 +0000
Message-ID: <34582.c363743978@nixpkgs.nixlore.dev>
In-Reply-To: <34582@nixpkgs.nixlore.dev>
References: <34582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34582#issuecomment-363743978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34582&attempt_id=2c0d6360-18e5-4259-bbec-c3aded3c00a0)

Partial log (click to expand)
```
shrinking /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/libexec/ext_ldap_group_acl
gzipping man pages under /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/share/man/
stripping (with flags -S) in /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/libexec  /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/bin  /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/sbin
patching script interpreter paths in /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23
/nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/libexec/url_fake_rewrite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7b94zsymp6g5rzp2pgwhpkw0idjg52x5-bash-4.4-p12/bin/sh"
/nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/libexec/basic_smb_auth.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7b94zsymp6g5rzp2pgwhpkw0idjg52x5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23...
moving /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/sbin/* to /nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23/bin
/nix/store/jcbz76j9wa23mwsww8m5blr19rg2gyws-squid-3.5.27
/nix/store/8p9ld4vhflx4vyiia3m8652s5mp1r6sd-squid-4.0.23
```
