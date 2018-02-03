From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 20:27:05 +0000
Message-ID: <33069.c362851542@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362851542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33069&attempt_id=973f2625-5aea-4548-8f7c-8aeb1179f7ae)

Partial log (click to expand)
```
Installing Lightyear/Char.ibc to /nix/store/cgn32wwnynwjnrkfj60jcx1chf9bn24z-lightyear-2017-09-10/lib/idris-1.2.0/lightyear/Lightyear
Installing Lightyear/Testing.ibc to /nix/store/cgn32wwnynwjnrkfj60jcx1chf9bn24z-lightyear-2017-09-10/lib/idris-1.2.0/lightyear/Lightyear
Installing 00lightyear-idx.ibc to /nix/store/cgn32wwnynwjnrkfj60jcx1chf9bn24z-lightyear-2017-09-10/lib/idris-1.2.0/lightyear
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cgn32wwnynwjnrkfj60jcx1chf9bn24z-lightyear-2017-09-10
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cgn32wwnynwjnrkfj60jcx1chf9bn24z-lightyear-2017-09-10/lib 
patching script interpreter paths in /nix/store/cgn32wwnynwjnrkfj60jcx1chf9bn24z-lightyear-2017-09-10
checking for references to /tmp/nix-build-lightyear-2017-09-10.drv-0 in /nix/store/cgn32wwnynwjnrkfj60jcx1chf9bn24z-lightyear-2017-09-10...
/nix/store/cgn32wwnynwjnrkfj60jcx1chf9bn24z-lightyear-2017-09-10
```
