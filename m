From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: 1.6.15 -> 1.6.19
Date: Thu, 08 Mar 2018 15:34:18 +0000
Message-ID: <36522.c371523270@nixpkgs.nixlore.dev>
In-Reply-To: <36522@nixpkgs.nixlore.dev>
References: <36522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36522#issuecomment-371523270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36522&attempt_id=65dc6eee-c907-4e1e-a458-40cd6bd5347e)

Partial log (click to expand)
```
shrinking /nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19/lib/freeswitch/mod/mod_b64.so
shrinking /nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19/lib/freeswitch/mod/mod_amr.so
shrinking /nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19/lib/libfreeswitch.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19/lib  /nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19/bin
patching script interpreter paths in /nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19
/nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19/bin/fsxs: interpreter directive changed from "/usr/bin/perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
/nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19/bin/gentls_cert: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19...
/nix/store/8n4iapk3nwjgzl9aa3g6rcj9big3rrkf-freeswitch-1.6.19
```
