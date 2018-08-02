From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] gnomeExtensions.system-monitor: init at v33 (cherry-picked from master)
Date: Thu, 02 Aug 2018 02:44:25 +0000
Message-ID: <43020.c409787891@nixpkgs.nixlore.dev>
In-Reply-To: <43020@nixpkgs.nixlore.dev>
References: <43020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43020#issuecomment-409787891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43020&attempt_id=6d48f400-047f-42c5-8ee9-2ed56fa5712c)

Attempted: gnomeExtensions.system-monitor

Partial log (click to expand)
```
installing
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1aqmyq09hi3m7nfkhmjwliz0bc382vn6-gnome-shell-system-monitor-33
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1aqmyq09hi3m7nfkhmjwliz0bc382vn6-gnome-shell-system-monitor-33
/nix/store/1aqmyq09hi3m7nfkhmjwliz0bc382vn6-gnome-shell-system-monitor-33/share/gnome-shell/extensions/system-monitor@paradoxxx.zero.gmail.com/gpu_usage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/1aqmyq09hi3m7nfkhmjwliz0bc382vn6-gnome-shell-system-monitor-33...
/nix/store/1aqmyq09hi3m7nfkhmjwliz0bc382vn6-gnome-shell-system-monitor-33
```
