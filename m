From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: 0.2.3 -> 0.2.4
Date: Thu, 18 Oct 2018 16:00:28 +0000
Message-ID: <48670.c431065697@nixpkgs.nixlore.dev>
In-Reply-To: <48670@nixpkgs.nixlore.dev>
References: <48670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48670#issuecomment-431065697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48670&attempt_id=a1a862ae-ada8-45de-9908-c7e00506269b)

Attempted: radiotray-ng

Partial log (click to expand)
```
Wrapping program /nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4/bin/rtng-bookmark-editor
shrinking RPATHs of ELF executables and libraries in /nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4
shrinking /nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4/bin/.radiotray-ng-wrapped
shrinking /nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4/bin/.rtng-bookmark-editor-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4/bin
patching script interpreter paths in /nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4
/nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4/bin/..rt2rtng-wrapped-wrapped: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4...
/nix/store/siknnib3fqy9vdms8jnrnq5f74xw1sv0-radiotray-ng-0.2.4
```
