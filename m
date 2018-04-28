From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Sat, 28 Apr 2018 23:05:48 +0000
Message-ID: <39506.c385211346@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-385211346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39506&attempt_id=898554b0-ce5d-4442-bc94-b3506559f719)

Attempted: curl, strongswan

Partial log (click to expand)
```
gzipping man pages under /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/lib  /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/libexec  /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/bin  /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/sbin
patching script interpreter paths in /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2
/nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2...
moving /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/sbin/* to /nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2/bin
/nix/store/32y95ccbc4whx77r50sha8kj51j00qv5-curl-7.59.0-bin
/nix/store/2vl2dq8gn748gv3si8hpx9ri84xkrddn-strongswan-5.6.2
```
