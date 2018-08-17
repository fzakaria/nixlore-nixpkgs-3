From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.8.0 -> 2.8.2
Date: Fri, 17 Aug 2018 12:27:15 +0000
Message-ID: <45251.c413849893@nixpkgs.nixlore.dev>
In-Reply-To: <45251@nixpkgs.nixlore.dev>
References: <45251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45251#issuecomment-413849893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45251&attempt_id=63d761ff-af26-4017-a050-c7b953d4eec9)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2/bin/metar_compare
shrinking /nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2/bin/gts_get
shrinking /nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2/bin/codes_parser
shrinking /nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2/bin/bufr_index_build
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2/lib  /nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2/bin
patching script interpreter paths in /nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2
/nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2...
/nix/store/n5sy08jswvkgyva47qag1glrkmz04kjw-eccodes-2.8.2
```
