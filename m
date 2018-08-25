From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 14:58:19 +0000
Message-ID: <45624.c415974876@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#issuecomment-415974876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45624&attempt_id=9db75fb4-f75b-4d67-9ee9-873d92c4d22f)

Attempted: extract_url

Partial log (click to expand)
```
install -m 644 *.1 /nix/store/gmyfb49lcjwkjxl8wf02mrwh86wx1a72-extract_url-1.6.2/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gmyfb49lcjwkjxl8wf02mrwh86wx1a72-extract_url-1.6.2
gzipping man pages under /nix/store/gmyfb49lcjwkjxl8wf02mrwh86wx1a72-extract_url-1.6.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmyfb49lcjwkjxl8wf02mrwh86wx1a72-extract_url-1.6.2/bin
patching script interpreter paths in /nix/store/gmyfb49lcjwkjxl8wf02mrwh86wx1a72-extract_url-1.6.2
/nix/store/gmyfb49lcjwkjxl8wf02mrwh86wx1a72-extract_url-1.6.2/bin/extract_url: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/gmyfb49lcjwkjxl8wf02mrwh86wx1a72-extract_url-1.6.2...
/nix/store/gmyfb49lcjwkjxl8wf02mrwh86wx1a72-extract_url-1.6.2
```
