From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.17 -> 4.18
Date: Wed, 28 Feb 2018 02:23:38 +0000
Message-ID: <35926.c369098915@nixpkgs.nixlore.dev>
In-Reply-To: <35926@nixpkgs.nixlore.dev>
References: <35926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35926#issuecomment-369098915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35926&attempt_id=059a5c68-8067-4dbe-b200-377873c46740)

Partial log (click to expand)
```
/nix/store/khzwd4a5xyxa31j475867nypin9pqw4l-nspr-4.18/lib/libplc4.dylib: fixing dylib
/nix/store/khzwd4a5xyxa31j475867nypin9pqw4l-nspr-4.18/lib/libnspr4.dylib: fixing dylib
/nix/store/khzwd4a5xyxa31j475867nypin9pqw4l-nspr-4.18/lib/libplds4.dylib: fixing dylib
/nix/store/khzwd4a5xyxa31j475867nypin9pqw4l-nspr-4.18/lib/libplc4.dylib: fixing dylib
/nix/store/khzwd4a5xyxa31j475867nypin9pqw4l-nspr-4.18/lib/libnspr4.dylib: fixing dylib
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gj79an6xclwm9g6lip7plycpki59zfh6-nspr-4.18-dev/lib  /nix/store/gj79an6xclwm9g6lip7plycpki59zfh6-nspr-4.18-dev/bin
patching script interpreter paths in /nix/store/gj79an6xclwm9g6lip7plycpki59zfh6-nspr-4.18-dev
/nix/store/gj79an6xclwm9g6lip7plycpki59zfh6-nspr-4.18-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/khzwd4a5xyxa31j475867nypin9pqw4l-nspr-4.18
```
