From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.28 -> 0.29
Date: Sat, 31 Mar 2018 12:26:11 +0000
Message-ID: <38212.c377689533@nixpkgs.nixlore.dev>
In-Reply-To: <38212@nixpkgs.nixlore.dev>
References: <38212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38212#issuecomment-377689533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38212&attempt_id=5846c845-34ad-4750-8ac9-df121d8148b7)

Attempted: libwacom

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pdk4f0vsb3ynh1jdvqfinji6grl47m8m-libwacom-0.29
shrinking /nix/store/pdk4f0vsb3ynh1jdvqfinji6grl47m8m-libwacom-0.29/lib/libwacom.so.2.6.1
shrinking /nix/store/pdk4f0vsb3ynh1jdvqfinji6grl47m8m-libwacom-0.29/bin/libwacom-list-local-devices
/nix/store/pdk4f0vsb3ynh1jdvqfinji6grl47m8m-libwacom-0.29
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdk4f0vsb3ynh1jdvqfinji6grl47m8m-libwacom-0.29/lib  /nix/store/pdk4f0vsb3ynh1jdvqfinji6grl47m8m-libwacom-0.29/bin
patching script interpreter paths in /nix/store/pdk4f0vsb3ynh1jdvqfinji6grl47m8m-libwacom-0.29
checking for references to /build in /nix/store/pdk4f0vsb3ynh1jdvqfinji6grl47m8m-libwacom-0.29...
```
