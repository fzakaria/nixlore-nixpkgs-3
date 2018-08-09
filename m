From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Staging next
Date: Thu, 09 Aug 2018 07:38:03 +0000
Message-ID: <44447.c411666477@nixpkgs.nixlore.dev>
In-Reply-To: <44447@nixpkgs.nixlore.dev>
References: <44447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44447#issuecomment-411666477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44447&attempt_id=1757ca42-41d6-4eb4-a246-5eb19f415dfb)

Attempted: file, glib, hydra, libuv, mesa_drivers, paprefs, pulseaudio, wxGTK30

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.objc4

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/33frl5f3c734d0g47djkvnpq42bpnxwq-hydra-2017-11-21
shrinking /nix/store/33frl5f3c734d0g47djkvnpq42bpnxwq-hydra-2017-11-21/bin/hydra-eval-jobs
shrinking /nix/store/33frl5f3c734d0g47djkvnpq42bpnxwq-hydra-2017-11-21/bin/hydra-evaluator
shrinking /nix/store/33frl5f3c734d0g47djkvnpq42bpnxwq-hydra-2017-11-21/bin/hydra-queue-runner
patching script interpreter paths in /nix/store/33frl5f3c734d0g47djkvnpq42bpnxwq-hydra-2017-11-21
checking for references to /build in /nix/store/33frl5f3c734d0g47djkvnpq42bpnxwq-hydra-2017-11-21...
finalPhase
build time elapsed:  0m0.615s 0m0.557s 1m36.283s 0m9.592s
```
