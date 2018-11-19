From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-session-ui: 4.6.1 -> 4.6.2
Date: Mon, 19 Nov 2018 21:14:54 +0000
Message-ID: <50784.c440043848@nixpkgs.nixlore.dev>
In-Reply-To: <50784@nixpkgs.nixlore.dev>
References: <50784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50784#issuecomment-440043848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50784&attempt_id=1ef35ccf-9389-4dfb-9c8c-b3648e71de1c)

Attempted: deepin.dde-session-ui

Partial log (click to expand)
```
shrinking /nix/store/hqf7vjk4qpqjrqrysmw83giim9kf2qyf-dde-session-ui-4.6.2/bin/lightdm-deepin-greeter
shrinking /nix/store/hqf7vjk4qpqjrqrysmw83giim9kf2qyf-dde-session-ui-4.6.2/bin/dde-wm-chooser
shrinking /nix/store/hqf7vjk4qpqjrqrysmw83giim9kf2qyf-dde-session-ui-4.6.2/bin/dmemory-warning-dialog
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqf7vjk4qpqjrqrysmw83giim9kf2qyf-dde-session-ui-4.6.2/lib  /nix/store/hqf7vjk4qpqjrqrysmw83giim9kf2qyf-dde-session-ui-4.6.2/bin
patching script interpreter paths in /nix/store/hqf7vjk4qpqjrqrysmw83giim9kf2qyf-dde-session-ui-4.6.2
checking for references to /build in /nix/store/hqf7vjk4qpqjrqrysmw83giim9kf2qyf-dde-session-ui-4.6.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/hqf7vjk4qpqjrqrysmw83giim9kf2qyf-dde-session-ui-4.6.2
```
