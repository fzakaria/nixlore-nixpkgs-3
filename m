From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Thu, 15 Nov 2018 02:05:01 +0000
Message-ID: <50212.c438889055@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438889055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=4a3e5940-b8d1-4af3-9de9-1139bd158947)

Attempted: qemu, talloc

Partial log (click to expand)
```
checking for references to /build in /nix/store/vidhvq0b6gwa4nzyd622yfa4sb4nsqyb-qemu-3.0.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/vidhvq0b6gwa4nzyd622yfa4sb4nsqyb-qemu-3.0.0
/nix/store/h50z2qsy9mpl3swqp5pzwp0q6nblc83a-talloc-2.1.14
```
