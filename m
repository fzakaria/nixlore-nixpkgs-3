From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Thu, 10 May 2018 20:32:34 +0000
Message-ID: <33371.c388176612@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-388176612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33371&attempt_id=e7cea754-cce0-48cf-aad7-a7992d49e7cf)

Attempted: tests.flatpak

Partial log (click to expand)
```
machine# Executing: Flatpak/test-extensions.sh.test
machine# Executing: Flatpak/test-extensions.sh.test
machine# Executing: Flatpak/test-extensions.sh.test
machine# Executing: Flatpak/test-extensions.sh.test
machine# Executing: Flatpak/test-extensions.sh.test
machine# Executing: Flatpak/test-extensions.sh.test
machine# Executing: Flatpak/test-extensions.sh.test
machine# Executing: Flatpak/test-extensions.sh.test
building of '/nix/store/rs8dqsnj1vdfgqm5hz2h1qaacj3xlp1m-vm-test-run-flatpak.drv' timed out after 4000 seconds
error: build of '/nix/store/rs8dqsnj1vdfgqm5hz2h1qaacj3xlp1m-vm-test-run-flatpak.drv' failed
```
