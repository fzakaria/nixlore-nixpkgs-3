From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: fix darwin build
Date: Thu, 05 Jul 2018 08:30:36 +0000
Message-ID: <43062.c402646259@nixpkgs.nixlore.dev>
In-Reply-To: <43062@nixpkgs.nixlore.dev>
References: <43062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43062#issuecomment-402646259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43062&attempt_id=f8a1e77f-b1c5-47cd-93cd-9840414a83fe)

Attempted: poppler_utils

Partial log (click to expand)
```
Patching '/nix/store/8kfiffq410v4z75q8rgn6s19xlwyrjim-poppler-utils-0.66.0-dev/lib/pkgconfig/poppler-glib.pc' includedir to output /nix/store/8kfiffq410v4z75q8rgn6s19xlwyrjim-poppler-utils-0.66.0-dev
Patching '/nix/store/8kfiffq410v4z75q8rgn6s19xlwyrjim-poppler-utils-0.66.0-dev/lib/pkgconfig/poppler-splash.pc' includedir to output /nix/store/8kfiffq410v4z75q8rgn6s19xlwyrjim-poppler-utils-0.66.0-dev
Patching '/nix/store/8kfiffq410v4z75q8rgn6s19xlwyrjim-poppler-utils-0.66.0-dev/lib/pkgconfig/poppler.pc' includedir to output /nix/store/8kfiffq410v4z75q8rgn6s19xlwyrjim-poppler-utils-0.66.0-dev
gzipping man pages under /nix/store/97l17y2914w998iyzpfhvgfi9g52kdl2-poppler-utils-0.66.0/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/97l17y2914w998iyzpfhvgfi9g52kdl2-poppler-utils-0.66.0/lib  /nix/store/97l17y2914w998iyzpfhvgfi9g52kdl2-poppler-utils-0.66.0/bin
patching script interpreter paths in /nix/store/97l17y2914w998iyzpfhvgfi9g52kdl2-poppler-utils-0.66.0
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kfiffq410v4z75q8rgn6s19xlwyrjim-poppler-utils-0.66.0-dev/lib
patching script interpreter paths in /nix/store/8kfiffq410v4z75q8rgn6s19xlwyrjim-poppler-utils-0.66.0-dev
```
