From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.46 -> 5.49
Date: Thu, 06 Sep 2018 17:35:51 +0000
Message-ID: <46172.c419179065@nixpkgs.nixlore.dev>
In-Reply-To: <46172@nixpkgs.nixlore.dev>
References: <46172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46172#issuecomment-419179065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46172&attempt_id=189b5fe4-aec2-4770-8e79-eaf91b3b7098)

Attempted: stunnel

Partial log (click to expand)
```
make[1]: Leaving directory '/build/stunnel-5.49'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2imhf0jksv61s8kz3g244c3bs8xbafcs-stunnel-5.49
shrinking /nix/store/2imhf0jksv61s8kz3g244c3bs8xbafcs-stunnel-5.49/lib/stunnel/libstunnel.so
shrinking /nix/store/2imhf0jksv61s8kz3g244c3bs8xbafcs-stunnel-5.49/bin/stunnel
gzipping man pages under /nix/store/2imhf0jksv61s8kz3g244c3bs8xbafcs-stunnel-5.49/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2imhf0jksv61s8kz3g244c3bs8xbafcs-stunnel-5.49/lib  /nix/store/2imhf0jksv61s8kz3g244c3bs8xbafcs-stunnel-5.49/bin
patching script interpreter paths in /nix/store/2imhf0jksv61s8kz3g244c3bs8xbafcs-stunnel-5.49
checking for references to /build in /nix/store/2imhf0jksv61s8kz3g244c3bs8xbafcs-stunnel-5.49...
```
