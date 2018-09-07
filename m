From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update dead homepage links
Date: Fri, 07 Sep 2018 23:35:25 +0000
Message-ID: <46347.c419592680@nixpkgs.nixlore.dev>
In-Reply-To: <46347@nixpkgs.nixlore.dev>
References: <46347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46347#issuecomment-419592680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46347&attempt_id=7fd61328-956f-44ec-9129-a4232237c650)

Attempted: x11_ssh_askpass

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l75ll4dj78p5i6mdl6aspklyw3vwrgl4-x11-ssh-askpass-1.2.4.1/libexec
patching script interpreter paths in /nix/store/l75ll4dj78p5i6mdl6aspklyw3vwrgl4-x11-ssh-askpass-1.2.4.1
checking for references to /build in /nix/store/l75ll4dj78p5i6mdl6aspklyw3vwrgl4-x11-ssh-askpass-1.2.4.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/8zf0wc4wx1v0fcfrs2xblj4yw3zi4x25-x11-ssh-askpass-1.2.4.1-man
gzipping man pages under /nix/store/8zf0wc4wx1v0fcfrs2xblj4yw3zi4x25-x11-ssh-askpass-1.2.4.1-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8zf0wc4wx1v0fcfrs2xblj4yw3zi4x25-x11-ssh-askpass-1.2.4.1-man
checking for references to /build in /nix/store/8zf0wc4wx1v0fcfrs2xblj4yw3zi4x25-x11-ssh-askpass-1.2.4.1-man...
/nix/store/l75ll4dj78p5i6mdl6aspklyw3vwrgl4-x11-ssh-askpass-1.2.4.1
```
