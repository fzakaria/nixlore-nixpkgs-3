From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.9.12 -> 0.10.0
Date: Thu, 15 Mar 2018 09:34:32 +0000
Message-ID: <37085.c373315081@nixpkgs.nixlore.dev>
In-Reply-To: <37085@nixpkgs.nixlore.dev>
References: <37085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37085#issuecomment-373315081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37085&attempt_id=ffe4a9f7-b301-42bc-b375-329be5177fd0)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0/lib/prosody/util/hashes.so
shrinking /nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0/lib/prosody/util/encodings.so
gzipping man pages under /nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0/lib  /nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0/bin
patching script interpreter paths in /nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0
/nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/h3npxp936hzh2x04fgs4g9dbv0l749g7-lua-5.1.5/bin/lua"
/nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/h3npxp936hzh2x04fgs4g9dbv0l749g7-lua-5.1.5/bin/lua"
checking for references to /build in /nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0...
/nix/store/xqihgqx337dcpwygsjx6sikj0ifnf8mx-prosody-0.10.0
```
