From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblangtag: bump to CLDR 33.1 unicode data
Date: Tue, 04 Sep 2018 17:23:22 +0000
Message-ID: <46050.c418450471@nixpkgs.nixlore.dev>
In-Reply-To: <46050@nixpkgs.nixlore.dev>
References: <46050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46050#issuecomment-418450471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46050&attempt_id=a076ba2b-c5c9-475d-b5e0-77904bd5848c)

Attempted: liblangtag

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1
shrinking /nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1/lib/liblangtag-gobject.so.0.3.0
shrinking /nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1/lib/liblangtag/liblangtag-ext-ldml-u.so
shrinking /nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1/lib/liblangtag/liblangtag-ext-ldml-t.so
shrinking /nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1/lib/liblangtag.so.1.4.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1/lib
patching script interpreter paths in /nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1
checking for references to /build in /nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1...
/nix/store/ric8pda3p8nh9mlbs0zwy491wmcl68gs-liblangtag-0.6.1
```
