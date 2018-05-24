From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.4.0 -> 18.5.0
Date: Thu, 24 May 2018 18:13:27 +0000
Message-ID: <41040.c391809945@nixpkgs.nixlore.dev>
In-Reply-To: <41040@nixpkgs.nixlore.dev>
References: <41040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41040#issuecomment-391809945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41040&attempt_id=9abb161a-fc8a-459c-aaa1-1e506f8b09dd)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/plb1sl6hjqnb4v21vf41v0kpl35rphgv-smplayer-18.5.0/bin/simple_web_server
shrinking /nix/store/plb1sl6hjqnb4v21vf41v0kpl35rphgv-smplayer-18.5.0/bin/smplayer
gzipping man pages under /nix/store/plb1sl6hjqnb4v21vf41v0kpl35rphgv-smplayer-18.5.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/plb1sl6hjqnb4v21vf41v0kpl35rphgv-smplayer-18.5.0/bin
patching script interpreter paths in /nix/store/plb1sl6hjqnb4v21vf41v0kpl35rphgv-smplayer-18.5.0
checking for references to /build in /nix/store/plb1sl6hjqnb4v21vf41v0kpl35rphgv-smplayer-18.5.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/plb1sl6hjqnb4v21vf41v0kpl35rphgv-smplayer-18.5.0
```
