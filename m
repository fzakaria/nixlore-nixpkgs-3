From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trufflehog: 2.0.91 -> 2.0.97
Date: Fri, 26 Oct 2018 07:55:34 +0000
Message-ID: <49133.c433321079@nixpkgs.nixlore.dev>
In-Reply-To: <49133@nixpkgs.nixlore.dev>
References: <49133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49133#issuecomment-433321079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49133&attempt_id=28fdf668-efcd-4c1d-bb9d-7fc0254e79c4)

Attempted: trufflehog

Partial log (click to expand)
```
Successfully installed truffleHog-2.0.97
/build/truffleHog-2.0.97
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aaykgb1fziqi77i9z68af3ca5dhhqbl0-truffleHog-2.0.97
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aaykgb1fziqi77i9z68af3ca5dhhqbl0-truffleHog-2.0.97/lib  /nix/store/aaykgb1fziqi77i9z68af3ca5dhhqbl0-truffleHog-2.0.97/bin
patching script interpreter paths in /nix/store/aaykgb1fziqi77i9z68af3ca5dhhqbl0-truffleHog-2.0.97
checking for references to /build in /nix/store/aaykgb1fziqi77i9z68af3ca5dhhqbl0-truffleHog-2.0.97...
wrapping `/nix/store/aaykgb1fziqi77i9z68af3ca5dhhqbl0-truffleHog-2.0.97/bin/trufflehog'...
/nix/store/aaykgb1fziqi77i9z68af3ca5dhhqbl0-truffleHog-2.0.97
```
