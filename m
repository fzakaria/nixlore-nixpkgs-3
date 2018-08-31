From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtkcore: init at 2.0.9
Date: Fri, 31 Aug 2018 22:11:55 +0000
Message-ID: <45887.c417802129@nixpkgs.nixlore.dev>
In-Reply-To: <45887@nixpkgs.nixlore.dev>
References: <45887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45887#issuecomment-417802129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45887&attempt_id=6410badf-ec4f-492e-9420-fd3426db4eae)

Attempted: deepin.dtkcore

Partial log (click to expand)
```
shrinking /nix/store/zrsngi30ykphxx0k9gdqvwgj8ipa53cz-dtkcore-2.0.9/lib/dtk2/dtk-settings
shrinking /nix/store/zrsngi30ykphxx0k9gdqvwgj8ipa53cz-dtkcore-2.0.9/lib/libdtkcore.so.2.0.6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrsngi30ykphxx0k9gdqvwgj8ipa53cz-dtkcore-2.0.9/lib
patching script interpreter paths in /nix/store/zrsngi30ykphxx0k9gdqvwgj8ipa53cz-dtkcore-2.0.9
checking for references to /build in /nix/store/zrsngi30ykphxx0k9gdqvwgj8ipa53cz-dtkcore-2.0.9...
wrapping `/nix/store/zrsngi30ykphxx0k9gdqvwgj8ipa53cz-dtkcore-2.0.9/lib/dtk2/dtk-translate.py'...
wrapping `/nix/store/zrsngi30ykphxx0k9gdqvwgj8ipa53cz-dtkcore-2.0.9/lib/dtk2/dtk-license.py'...
postPatchMkspecs
/nix/store/zrsngi30ykphxx0k9gdqvwgj8ipa53cz-dtkcore-2.0.9
```
