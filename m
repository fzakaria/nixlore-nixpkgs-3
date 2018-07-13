From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: 3.1 -> 3.2
Date: Fri, 13 Jul 2018 10:35:57 +0000
Message-ID: <43472.c404795392@nixpkgs.nixlore.dev>
In-Reply-To: <43472@nixpkgs.nixlore.dev>
References: <43472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43472#issuecomment-404795392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43472&attempt_id=51f14d05-1894-4027-a448-ee6cb893dcf7)

Attempted: golly

Partial log (click to expand)
```
make[1]: Leaving directory '/build/golly-3.2-src/gui-wx/configure'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l9z81w916kmha6h0jfj24zihzlpcvlr9-golly-3.2
shrinking /nix/store/l9z81w916kmha6h0jfj24zihzlpcvlr9-golly-3.2/bin/bgolly
shrinking /nix/store/l9z81w916kmha6h0jfj24zihzlpcvlr9-golly-3.2/bin/golly
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9z81w916kmha6h0jfj24zihzlpcvlr9-golly-3.2/bin
patching script interpreter paths in /nix/store/l9z81w916kmha6h0jfj24zihzlpcvlr9-golly-3.2
checking for references to /build in /nix/store/l9z81w916kmha6h0jfj24zihzlpcvlr9-golly-3.2...
/nix/store/l9z81w916kmha6h0jfj24zihzlpcvlr9-golly-3.2
```
