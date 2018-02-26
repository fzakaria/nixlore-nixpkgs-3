From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 17.9.0 -> 18.2.2
Date: Mon, 26 Feb 2018 18:46:26 +0000
Message-ID: <34784.c368605726@nixpkgs.nixlore.dev>
In-Reply-To: <34784@nixpkgs.nixlore.dev>
References: <34784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34784#issuecomment-368605726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34784&attempt_id=d9235e2d-c1be-4cc9-96b5-088285b02c43)

Partial log (click to expand)
```
shrinking /nix/store/m6jjq45w9b0ccssmz1pfq89fcxlhb1qv-smplayer-18.2.2/bin/simple_web_server
shrinking /nix/store/m6jjq45w9b0ccssmz1pfq89fcxlhb1qv-smplayer-18.2.2/bin/smplayer
gzipping man pages under /nix/store/m6jjq45w9b0ccssmz1pfq89fcxlhb1qv-smplayer-18.2.2/share/man/
strip is /nix/store/ggjc1mfsicyq31xlg5d51hl9lc21wxnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6jjq45w9b0ccssmz1pfq89fcxlhb1qv-smplayer-18.2.2/bin
patching script interpreter paths in /nix/store/m6jjq45w9b0ccssmz1pfq89fcxlhb1qv-smplayer-18.2.2
checking for references to /build in /nix/store/m6jjq45w9b0ccssmz1pfq89fcxlhb1qv-smplayer-18.2.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/m6jjq45w9b0ccssmz1pfq89fcxlhb1qv-smplayer-18.2.2
```
