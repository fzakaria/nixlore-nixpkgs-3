From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] gnomeExtensions.system-monitor: init at v33 (cherry-picked from master)
Date: Thu, 02 Aug 2018 02:44:36 +0000
Message-ID: <43020.c409787921@nixpkgs.nixlore.dev>
In-Reply-To: <43020@nixpkgs.nixlore.dev>
References: <43020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43020#issuecomment-409787921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43020&attempt_id=edd55136-7809-44dd-9b35-eb0f308cd043)

Attempted: gnomeExtensions.system-monitor

Partial log (click to expand)
```
installing
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ci9785681945r6gdpcqnmarj46w184nl-gnome-shell-system-monitor-33
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ci9785681945r6gdpcqnmarj46w184nl-gnome-shell-system-monitor-33
/nix/store/ci9785681945r6gdpcqnmarj46w184nl-gnome-shell-system-monitor-33/share/gnome-shell/extensions/system-monitor@paradoxxx.zero.gmail.com/gpu_usage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/ci9785681945r6gdpcqnmarj46w184nl-gnome-shell-system-monitor-33...
/nix/store/ci9785681945r6gdpcqnmarj46w184nl-gnome-shell-system-monitor-33
```
