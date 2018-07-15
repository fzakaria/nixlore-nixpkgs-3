From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.0-rc4 -> 1.2.0-rc6
Date: Sun, 15 Jul 2018 21:42:48 +0000
Message-ID: <43584.c405120595@nixpkgs.nixlore.dev>
In-Reply-To: <43584@nixpkgs.nixlore.dev>
References: <43584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43584#issuecomment-405120595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43584&attempt_id=c29b07cf-13c4-4225-a262-0c6c8e143269)

Attempted: lmms

Partial log (click to expand)
```
shrinking /nix/store/wvw5yj0ia2n4l77i5pswwv9ijmjv98q9-lmms-1.2.0-rc6/lib/lmms/libaudiofileprocessor.so
shrinking /nix/store/wvw5yj0ia2n4l77i5pswwv9ijmjv98q9-lmms-1.2.0-rc6/bin/lmms
gzipping man pages under /nix/store/wvw5yj0ia2n4l77i5pswwv9ijmjv98q9-lmms-1.2.0-rc6/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wvw5yj0ia2n4l77i5pswwv9ijmjv98q9-lmms-1.2.0-rc6/lib  /nix/store/wvw5yj0ia2n4l77i5pswwv9ijmjv98q9-lmms-1.2.0-rc6/bin
patching script interpreter paths in /nix/store/wvw5yj0ia2n4l77i5pswwv9ijmjv98q9-lmms-1.2.0-rc6
checking for references to /build in /nix/store/wvw5yj0ia2n4l77i5pswwv9ijmjv98q9-lmms-1.2.0-rc6...
postPatchMkspecs
postPatchMkspecs
/nix/store/wvw5yj0ia2n4l77i5pswwv9ijmjv98q9-lmms-1.2.0-rc6
```
