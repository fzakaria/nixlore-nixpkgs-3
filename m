From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timewarrior: enable for darwin
Date: Tue, 13 Mar 2018 18:25:09 +0000
Message-ID: <36913.c372769620@nixpkgs.nixlore.dev>
In-Reply-To: <36913@nixpkgs.nixlore.dev>
References: <36913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36913#issuecomment-372769620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36913&attempt_id=db24ae50-157b-469b-8080-cdf73761d9e7)

Attempted: timewarrior

Partial log (click to expand)
```
-- Installing: /nix/store/6am584p5ha0kqk5y5mkw96qd646lq8y9-timewarrior-1.1.1/share/doc/timew/doc/themes/dark_green.theme
-- Installing: /nix/store/6am584p5ha0kqk5y5mkw96qd646lq8y9-timewarrior-1.1.1/share/doc/timew/doc/themes/dark_red.theme
-- Installing: /nix/store/6am584p5ha0kqk5y5mkw96qd646lq8y9-timewarrior-1.1.1/share/doc/timew/ext/on-modify.timewarrior
-- Installing: /nix/store/6am584p5ha0kqk5y5mkw96qd646lq8y9-timewarrior-1.1.1/share/doc/timew/ext/totals.py
post-installation fixup
gzipping man pages under /nix/store/6am584p5ha0kqk5y5mkw96qd646lq8y9-timewarrior-1.1.1/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6am584p5ha0kqk5y5mkw96qd646lq8y9-timewarrior-1.1.1/bin
patching script interpreter paths in /nix/store/6am584p5ha0kqk5y5mkw96qd646lq8y9-timewarrior-1.1.1
/nix/store/6am584p5ha0kqk5y5mkw96qd646lq8y9-timewarrior-1.1.1
```
