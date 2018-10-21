From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-session-ui: init at 4.5.1.10
Date: Sun, 21 Oct 2018 17:06:28 +0000
Message-ID: <48785.c431685859@nixpkgs.nixlore.dev>
In-Reply-To: <48785@nixpkgs.nixlore.dev>
References: <48785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48785#issuecomment-431685859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48785&attempt_id=e7d27f81-5cbf-4f95-9114-1fd7b72e2520)

Attempted: deepin.dde-session-ui

Partial log (click to expand)
```
shrinking /nix/store/kvqlkamf5v7bg3rhd35yy4n469k7w5v8-dde-session-ui-4.5.1.10/bin/lightdm-deepin-greeter
shrinking /nix/store/kvqlkamf5v7bg3rhd35yy4n469k7w5v8-dde-session-ui-4.5.1.10/bin/dde-switchtogreeter
shrinking /nix/store/kvqlkamf5v7bg3rhd35yy4n469k7w5v8-dde-session-ui-4.5.1.10/bin/dmemory-warning-dialog
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvqlkamf5v7bg3rhd35yy4n469k7w5v8-dde-session-ui-4.5.1.10/lib  /nix/store/kvqlkamf5v7bg3rhd35yy4n469k7w5v8-dde-session-ui-4.5.1.10/bin
patching script interpreter paths in /nix/store/kvqlkamf5v7bg3rhd35yy4n469k7w5v8-dde-session-ui-4.5.1.10
checking for references to /build in /nix/store/kvqlkamf5v7bg3rhd35yy4n469k7w5v8-dde-session-ui-4.5.1.10...
postPatchMkspecs
postPatchMkspecs
/nix/store/kvqlkamf5v7bg3rhd35yy4n469k7w5v8-dde-session-ui-4.5.1.10
```
