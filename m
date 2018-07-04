From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 0.99.1 -> 0.99.2
Date: Wed, 04 Jul 2018 16:43:42 +0000
Message-ID: <43011.c402524611@nixpkgs.nixlore.dev>
In-Reply-To: <43011@nixpkgs.nixlore.dev>
References: <43011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43011#issuecomment-402524611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43011&attempt_id=c3b5d62e-570e-4b29-b78c-40afd197973d)

Attempted: tests.flatpak

Partial log (click to expand)
```
machine# 127.0.0.1 - - [04/Jul/2018 16:39:46] "GET /test/summary.sig HTTP/1.1" 200 -
machine# 127.0.0.1 - - [04/Jul/2018 16:39:46] "GET /test/summary HTTP/1.1" 200 -
machine# [ 3989.005599] gnome-desktop-testing-runner[928]: Executing: flatpak/test-repo-system.sh.test
machine# [ 3990.470805] flatpak[6513]: libostree pull from 'local-test-no-gpg-repo' for runtime/org.test.Platform/x86_64/master complete
machine# security: GPG: disabled
machine# non-delta: meta: 1 content: 0
machine# transfer: secs: 3 size: 336 bytes
machine# [ 3994.006112] gnome-desktop-testing-runner[928]: Executing: flatpak/test-repo-system.sh.test
building of '/nix/store/x1ip5nq0mgq7l56aarx53xgsz0gjy179-vm-test-run-flatpak.drv' timed out after 4000 seconds
error: build of '/nix/store/x1ip5nq0mgq7l56aarx53xgsz0gjy179-vm-test-run-flatpak.drv' failed
```
