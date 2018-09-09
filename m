From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: 0.12.4 -> 0.12.5, use Qt5
Date: Sun, 09 Sep 2018 13:57:18 +0000
Message-ID: <46392.c419717734@nixpkgs.nixlore.dev>
In-Reply-To: <46392@nixpkgs.nixlore.dev>
References: <46392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46392#issuecomment-419717734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46392&attempt_id=91677eb2-17e4-41c6-b78b-fae627e31631)

Attempted: wkhtmltopdf

Partial log (click to expand)
```
shrinking /nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5/lib/libwkhtmltox.so.0.12.5
shrinking /nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5/bin/wkhtmltoimage
shrinking /nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5/bin/wkhtmltopdf
gzipping man pages under /nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5/lib  /nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5/bin
patching script interpreter paths in /nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5
checking for references to /build in /nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5...
postPatchMkspecs
/nix/store/gwsql5aha6k0aqi4pp3y9715lblbvw3n-wkhtmltopdf-0.12.5
```
