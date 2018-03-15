From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.7 -> 2.9.8
Date: Thu, 15 Mar 2018 03:32:43 +0000
Message-ID: <37058.c373249998@nixpkgs.nixlore.dev>
In-Reply-To: <37058@nixpkgs.nixlore.dev>
References: <37058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37058#issuecomment-373249998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37058&attempt_id=bf535614-692c-4938-8409-cc167d5dda83)

Attempted: libxml2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jvy9p1w4z51c6zhr6xm883jz3mzrh02q-libxml2-2.9.8-py/lib
patching script interpreter paths in /nix/store/jvy9p1w4z51c6zhr6xm883jz3mzrh02q-libxml2-2.9.8-py
checking for references to /build in /nix/store/jvy9p1w4z51c6zhr6xm883jz3mzrh02q-libxml2-2.9.8-py...
Moving /nix/store/hbr01pckw3r0h045ydmkc0p5jpj0yw8d-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/pa3x6ynhbxaw9j2gbfm2jdq63jf8k102-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/hbr01pckw3r0h045ydmkc0p5jpj0yw8d-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/kl9mkslgb9whv3gczzpcj29csqvakvsy-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/pa3x6ynhbxaw9j2gbfm2jdq63jf8k102-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/kl9mkslgb9whv3gczzpcj29csqvakvsy-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/27s16kdfv1k4v7v0whlaf9jwqw7fxyfx-libxml2-2.9.8-man/share/man/man1 to /nix/store/hbr01pckw3r0h045ydmkc0p5jpj0yw8d-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/27s16kdfv1k4v7v0whlaf9jwqw7fxyfx-libxml2-2.9.8-man/share/man': Directory not empty
/nix/store/hbr01pckw3r0h045ydmkc0p5jpj0yw8d-libxml2-2.9.8-bin
```
