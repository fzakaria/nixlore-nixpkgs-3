From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.sseclient: 0.0.19 -> 0.0.20
Date: Sun, 18 Nov 2018 20:44:12 +0000
Message-ID: <50587.c439724287@nixpkgs.nixlore.dev>
In-Reply-To: <50587@nixpkgs.nixlore.dev>
References: <50587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50587#issuecomment-439724287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50587&attempt_id=929e60a4-f589-45b7-9c5f-63db8c1af877)

Attempted: appdaemon

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed appdaemon-3.0.2
/build/appdaemon-3.0.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6vk3njzlm1pm2w6420l4grsf47hq5h5-appdaemon-3.0.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6vk3njzlm1pm2w6420l4grsf47hq5h5-appdaemon-3.0.2/lib  /nix/store/g6vk3njzlm1pm2w6420l4grsf47hq5h5-appdaemon-3.0.2/bin
patching script interpreter paths in /nix/store/g6vk3njzlm1pm2w6420l4grsf47hq5h5-appdaemon-3.0.2
checking for references to /build in /nix/store/g6vk3njzlm1pm2w6420l4grsf47hq5h5-appdaemon-3.0.2...
wrapping `/nix/store/g6vk3njzlm1pm2w6420l4grsf47hq5h5-appdaemon-3.0.2/bin/appdaemon'...
```
