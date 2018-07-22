From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yakuake: fix meta
Date: Sun, 22 Jul 2018 22:08:40 +0000
Message-ID: <43979.c406900926@nixpkgs.nixlore.dev>
In-Reply-To: <43979@nixpkgs.nixlore.dev>
References: <43979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43979#issuecomment-406900926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43979&attempt_id=02645b91-cab5-4ada-ba1a-48fa008979d7)

Attempted: yakuake

Partial log (click to expand)
```
shrinking /nix/store/3lv585cambvqgl8i3gk33cl27g38jana-konsole-18.04.3/lib/libkonsoleprivate.so.18.04.3
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3lv585cambvqgl8i3gk33cl27g38jana-konsole-18.04.3/lib  /nix/store/3lv585cambvqgl8i3gk33cl27g38jana-konsole-18.04.3/bin
patching script interpreter paths in /nix/store/3lv585cambvqgl8i3gk33cl27g38jana-konsole-18.04.3
/nix/store/3lv585cambvqgl8i3gk33cl27g38jana-konsole-18.04.3/bin/konsoleprofile: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3lv585cambvqgl8i3gk33cl27g38jana-konsole-18.04.3...
postPatchMkspecs
postPatchMkspecs
cannot build derivation '/nix/store/j2d916fwafqw9klls78wkp5cangbvw5c-yakuake-3.0.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j2d916fwafqw9klls78wkp5cangbvw5c-yakuake-3.0.5.drv' failed
```
