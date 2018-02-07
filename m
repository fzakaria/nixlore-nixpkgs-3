From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] squid: fix CVE-2018-1000024 & CVE-2018-1000027
Date: Wed, 07 Feb 2018 10:55:08 +0000
Message-ID: <34582.c363732692@nixpkgs.nixlore.dev>
In-Reply-To: <34582@nixpkgs.nixlore.dev>
References: <34582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34582#issuecomment-363732692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34582&attempt_id=4dd0b53d-7318-4891-beef-393eaf5710e0)

Partial log (click to expand)
```
shrinking /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/bin/purge
gzipping man pages under /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/share/man/
stripping (with flags -S) in /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/libexec  /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/bin  /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/sbin 
patching script interpreter paths in /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23
/nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/libexec/basic_smb_auth.sh: interpreter directive changed from "/bin/sh" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/sh"
/nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/libexec/url_fake_rewrite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-squid-4.0.23.drv-0 in /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23...
moving /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/sbin/* to /nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23/bin
/nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27
/nix/store/vi0246zfswrsrhxzzqnrpqzpn7gc22v4-squid-4.0.23
```
