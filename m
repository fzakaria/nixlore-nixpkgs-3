From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lightdm: 1.26.0 -> 1.28.0
Date: Thu, 30 Aug 2018 22:36:52 +0000
Message-ID: <45823.c417489651@nixpkgs.nixlore.dev>
In-Reply-To: <45823@nixpkgs.nixlore.dev>
References: <45823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45823#issuecomment-417489651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45823&attempt_id=5f2d5416-6f5c-4b86-924e-7a9c5f64b01e)

Attempted: lightdm

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0/lib  /nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0/libexec  /nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0/bin  /nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0/sbin
patching script interpreter paths in /nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0
checking for references to /build in /nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0...
moving /nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0/sbin/* to /nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/b75p8r9ipb38pdlvxp60s9jq1s6d5r9j-lightdm-1.28.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b75p8r9ipb38pdlvxp60s9jq1s6d5r9j-lightdm-1.28.0-dev/lib
patching script interpreter paths in /nix/store/b75p8r9ipb38pdlvxp60s9jq1s6d5r9j-lightdm-1.28.0-dev
checking for references to /build in /nix/store/b75p8r9ipb38pdlvxp60s9jq1s6d5r9j-lightdm-1.28.0-dev...
/nix/store/1zwghhbyaib51d32n04ah99xw5kv098k-lightdm-1.28.0
```
