From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:50:02 +0000
Message-ID: <45521.c415595821@nixpkgs.nixlore.dev>
In-Reply-To: <45521@nixpkgs.nixlore.dev>
References: <45521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45521#issuecomment-415595821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45521&attempt_id=7fd55f82-1fd7-413c-99eb-650d536a57b8)

Attempted: samplv1

Partial log (click to expand)
```
shrinking /nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2/lib/lv2/samplv1.lv2/samplv1.so
shrinking /nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2/lib/libsamplv1.so.0.9.2
shrinking /nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2/bin/samplv1_jack
gzipping man pages under /nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2/lib  /nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2/bin
patching script interpreter paths in /nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2
checking for references to /build in /nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2...
postPatchMkspecs
/nix/store/dv45srgiw8idq9wz4z9vyz8v4r8g5pw4-samplv1-0.9.2
```
