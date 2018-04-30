From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.63.0 -> 0.64.0
Date: Mon, 30 Apr 2018 20:10:12 +0000
Message-ID: <39742.c385513886@nixpkgs.nixlore.dev>
In-Reply-To: <39742@nixpkgs.nixlore.dev>
References: <39742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39742#issuecomment-385513886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39742&attempt_id=be4c19a8-642d-4cea-9a1f-32ed5482e38d)

Attempted: poppler_utils

Partial log (click to expand)
```
gzipping man pages under /nix/store/swmqa4yfknnsqr5kmpivm91zgzn2px0c-poppler-utils-0.64.0/share/man/
strip is /nix/store/sp20jsyax3nv6g16ybyn01lhvz6qjy6l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/swmqa4yfknnsqr5kmpivm91zgzn2px0c-poppler-utils-0.64.0/lib  /nix/store/swmqa4yfknnsqr5kmpivm91zgzn2px0c-poppler-utils-0.64.0/bin
patching script interpreter paths in /nix/store/swmqa4yfknnsqr5kmpivm91zgzn2px0c-poppler-utils-0.64.0
checking for references to /build in /nix/store/swmqa4yfknnsqr5kmpivm91zgzn2px0c-poppler-utils-0.64.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/pac2lxkvcpv1wblsqwc2ryfxdqksdbng-poppler-utils-0.64.0-dev
strip is /nix/store/sp20jsyax3nv6g16ybyn01lhvz6qjy6l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pac2lxkvcpv1wblsqwc2ryfxdqksdbng-poppler-utils-0.64.0-dev/lib
patching script interpreter paths in /nix/store/pac2lxkvcpv1wblsqwc2ryfxdqksdbng-poppler-utils-0.64.0-dev
checking for references to /build in /nix/store/pac2lxkvcpv1wblsqwc2ryfxdqksdbng-poppler-utils-0.64.0-dev...
```
