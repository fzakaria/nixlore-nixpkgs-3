From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: 0.12.4 -> 0.12.5, use Qt5
Date: Sun, 09 Sep 2018 13:58:02 +0000
Message-ID: <46392.c419717775@nixpkgs.nixlore.dev>
In-Reply-To: <46392@nixpkgs.nixlore.dev>
References: <46392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46392#issuecomment-419717775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46392&attempt_id=f165b22f-9189-4c2a-a7fd-dd48e3c4caed)

Attempted: wkhtmltopdf

Partial log (click to expand)
```
shrinking /nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5/bin/wkhtmltoimage
shrinking /nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5/bin/wkhtmltopdf
shrinking /nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5/lib/libwkhtmltox.so.0.12.5
gzipping man pages under /nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5/lib  /nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5/bin
patching script interpreter paths in /nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5
checking for references to /build in /nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5...
postPatchMkspecs
/nix/store/mihggs5yi968268qapcmwzsvwxkqnhyn-wkhtmltopdf-0.12.5
```
