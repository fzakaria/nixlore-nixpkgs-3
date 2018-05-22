From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: 2017-10-05 -> 2018-05-22
Date: Tue, 22 May 2018 21:51:17 +0000
Message-ID: <40940.c391152508@nixpkgs.nixlore.dev>
In-Reply-To: <40940@nixpkgs.nixlore.dev>
References: <40940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40940#issuecomment-391152508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40940&attempt_id=bc1bbe83-0bc3-4c61-950a-529ef7fc74cf)

Attempted: bloaty

Partial log (click to expand)
```
Total Test time (real) =   2.28 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/irnrwraxhdw0wk1x2mp649wcn2ws5ncb-bloaty-2018-05-22
shrinking /nix/store/irnrwraxhdw0wk1x2mp649wcn2ws5ncb-bloaty-2018-05-22/bin/bloaty
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/irnrwraxhdw0wk1x2mp649wcn2ws5ncb-bloaty-2018-05-22/lib  /nix/store/irnrwraxhdw0wk1x2mp649wcn2ws5ncb-bloaty-2018-05-22/bin
patching script interpreter paths in /nix/store/irnrwraxhdw0wk1x2mp649wcn2ws5ncb-bloaty-2018-05-22
checking for references to /build in /nix/store/irnrwraxhdw0wk1x2mp649wcn2ws5ncb-bloaty-2018-05-22...
/nix/store/irnrwraxhdw0wk1x2mp649wcn2ws5ncb-bloaty-2018-05-22
```
