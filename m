From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-desktop-base: init at 2018.7.23
Date: Tue, 16 Oct 2018 11:17:37 +0000
Message-ID: <48552.c430199001@nixpkgs.nixlore.dev>
In-Reply-To: <48552@nixpkgs.nixlore.dev>
References: <48552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48552#issuecomment-430199001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48552&attempt_id=abedc09b-9b23-4881-8ca5-72d80428b187)

Attempted: deepin.deepin-desktop-base

Partial log (click to expand)
```
echo "15.5,Panda,panda,2017-11-15" >> /nix/store/bn487h9kzyg3q2inj99wjkd289bbjyw6-deepin-desktop-base-2018.7.23/share/distro-info/deepin.csv
echo "15.6,Panda,panda,2018-06-15" >> /nix/store/bn487h9kzyg3q2inj99wjkd289bbjyw6-deepin-desktop-base-2018.7.23/share/distro-info/deepin.csv
echo "15.7,Panda,panda,2018-08-15" >> /nix/store/bn487h9kzyg3q2inj99wjkd289bbjyw6-deepin-desktop-base-2018.7.23/share/distro-info/deepin.csv
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bn487h9kzyg3q2inj99wjkd289bbjyw6-deepin-desktop-base-2018.7.23
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bn487h9kzyg3q2inj99wjkd289bbjyw6-deepin-desktop-base-2018.7.23/lib
patching script interpreter paths in /nix/store/bn487h9kzyg3q2inj99wjkd289bbjyw6-deepin-desktop-base-2018.7.23
checking for references to /build in /nix/store/bn487h9kzyg3q2inj99wjkd289bbjyw6-deepin-desktop-base-2018.7.23...
/nix/store/bn487h9kzyg3q2inj99wjkd289bbjyw6-deepin-desktop-base-2018.7.23
```
