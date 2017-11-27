From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Powerdns multiple CVE's
Date: Mon, 27 Nov 2017 17:54:48 +0000
Message-ID: <32116.r79255719@nixpkgs.nixlore.dev>
In-Reply-To: <32116@nixpkgs.nixlore.dev>
References: <32116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32116#pullrequestreview-79255719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7
shrinking /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7/bin/rec_control
shrinking /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7/sbin/pdns_recursor
gzipping man pages under /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7/share/man/
stripping (with flags -S) in /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7/bin  /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7/sbin 
patching script interpreter paths in /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7
checking for references to /tmp/nix-build-pdns-recursor-4.0.7.drv-0 in /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7...
moving /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7/sbin/* to /nix/store/q2vv8fpnmskvg6z8savpmdjrisd66lhl-pdns-recursor-4.0.7/bin
error: build of ‘/nix/store/ib44vpxk9fifbb968i4smas4gwsv8srm-powerdns-4.0.5.drv’ failed
```
