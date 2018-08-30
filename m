From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pywatchman: 1.3.0 -> 1.4.1
Date: Thu, 30 Aug 2018 15:47:33 +0000
Message-ID: <45732.c417368047@nixpkgs.nixlore.dev>
In-Reply-To: <45732@nixpkgs.nixlore.dev>
References: <45732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45732#issuecomment-417368047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45732&attempt_id=2da1399a-7d55-4436-a154-accd8c9d1704)

Attempted: python2.pkgs.pywatchman, python3.pkgs.pywatchman

Partial log (click to expand)
```
wrapping `/nix/store/fsw6831rpgydsym0pbpli693c9y88r28-python2.7-pywatchman-1.4.1/bin/watchman-make'...
/private/tmp/nix-build-python3.6-pywatchman-1.4.1.drv-0/pywatchman-1.4.1
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bm5j1fb0h7p17wxlsg4aa44269c72crr-python3.6-pywatchman-1.4.1/lib  /nix/store/bm5j1fb0h7p17wxlsg4aa44269c72crr-python3.6-pywatchman-1.4.1/bin
patching script interpreter paths in /nix/store/bm5j1fb0h7p17wxlsg4aa44269c72crr-python3.6-pywatchman-1.4.1
wrapping `/nix/store/bm5j1fb0h7p17wxlsg4aa44269c72crr-python3.6-pywatchman-1.4.1/bin/watchman-wait'...
wrapping `/nix/store/bm5j1fb0h7p17wxlsg4aa44269c72crr-python3.6-pywatchman-1.4.1/bin/watchman-make'...
/nix/store/fsw6831rpgydsym0pbpli693c9y88r28-python2.7-pywatchman-1.4.1
/nix/store/bm5j1fb0h7p17wxlsg4aa44269c72crr-python3.6-pywatchman-1.4.1
```
