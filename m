From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] communi: fix darwin build
Date: Sat, 17 Mar 2018 15:58:11 +0000
Message-ID: <37253.c373930927@nixpkgs.nixlore.dev>
In-Reply-To: <37253@nixpkgs.nixlore.dev>
References: <37253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37253#issuecomment-373930927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37253&attempt_id=23fd8186-8feb-4a84-beae-38e680dbb7f7)

Attempted: communi

Partial log (click to expand)
```
shrinking /nix/store/y9zaxs3g4xqqhlqprsiiyf1ri6s4yg05-communi-3.5.0/lib/communi/plugins/libawayplugin.so
shrinking /nix/store/y9zaxs3g4xqqhlqprsiiyf1ri6s4yg05-communi-3.5.0/lib/libCommuni.so.1.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y9zaxs3g4xqqhlqprsiiyf1ri6s4yg05-communi-3.5.0/lib  /nix/store/y9zaxs3g4xqqhlqprsiiyf1ri6s4yg05-communi-3.5.0/bin
patching script interpreter paths in /nix/store/y9zaxs3g4xqqhlqprsiiyf1ri6s4yg05-communi-3.5.0
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/y9zaxs3g4xqqhlqprsiiyf1ri6s4yg05-communi-3.5.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/y9zaxs3g4xqqhlqprsiiyf1ri6s4yg05-communi-3.5.0
```
