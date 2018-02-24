From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: patch broken go version check
Date: Sat, 24 Feb 2018 01:37:06 +0000
Message-ID: <35425.c368185967@nixpkgs.nixlore.dev>
In-Reply-To: <35425@nixpkgs.nixlore.dev>
References: <35425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35425#issuecomment-368185967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35425&attempt_id=c9b13f39-b5a6-4f1c-9241-d07055225589)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/kfsamz5vbpayyjgq1g85jvw9h8ymdxk8-kubernetes-1.9.1-man
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/kfsamz5vbpayyjgq1g85jvw9h8ymdxk8-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/x5w1s63l5z9x9jlymr8hycrq6x7gfl8f-kubernetes-1.9.1-pause
shrinking /nix/store/x5w1s63l5z9x9jlymr8hycrq6x7gfl8f-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5w1s63l5z9x9jlymr8hycrq6x7gfl8f-kubernetes-1.9.1-pause/bin 
patching script interpreter paths in /nix/store/x5w1s63l5z9x9jlymr8hycrq6x7gfl8f-kubernetes-1.9.1-pause
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/x5w1s63l5z9x9jlymr8hycrq6x7gfl8f-kubernetes-1.9.1-pause...
/nix/store/3brjqv4kfa02bhlpzijn5ahf48yigkjn-kubernetes-1.9.1
```
