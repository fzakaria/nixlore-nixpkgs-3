From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Wed, 25 Apr 2018 21:45:40 +0000
Message-ID: <39506.c384444498@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-384444498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39506&attempt_id=71a49cee-fcf2-4651-84c5-86c781b32dc6)

Attempted: strongswan

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/lib  /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/libexec  /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/bin  /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/sbin
patching script interpreter paths in /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2
/nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2...
moving /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/sbin/* to /nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2/bin
/nix/store/mrir202zdxbn8cydzjh8xbrpl50bcy6d-strongswan-5.6.2
```
