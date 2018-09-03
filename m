From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.3 -> 4.1.4
Date: Mon, 03 Sep 2018 20:14:50 +0000
Message-ID: <45984.c418187108@nixpkgs.nixlore.dev>
In-Reply-To: <45984@nixpkgs.nixlore.dev>
References: <45984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45984#issuecomment-418187108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45984&attempt_id=c6716338-b8a4-4911-8c6c-738c1c93f684)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4
shrinking /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4/bin/rec_control
shrinking /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4/sbin/pdns_recursor
gzipping man pages under /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4/bin  /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4/sbin
patching script interpreter paths in /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4
checking for references to /build in /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4...
moving /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4/sbin/* to /nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4/bin
/nix/store/5w1rzskjdgh06gbaidlcpmgwsc95zamy-pdns-recursor-4.1.4
```
