From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Sat, 11 Aug 2018 20:27:32 +0000
Message-ID: <44186.c412299615@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-412299615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=9bf65213-5d87-4fff-933b-c6dd02d38bdd)

Attempted: xcbuild

Partial log (click to expand)
```
building '/nix/store/7ai8hzp9pn9887awlc3x8ylg98cd0fml-Toolchains.drv'...
building '/nix/store/xbklhymrnsla5wdkw613wcx6ha1wv2m6-version.plist.drv'...
building '/nix/store/gkzfrgqd9wpm1sxy5ddx98pqrprr29la-xcode-select.drv'...
building '/nix/store/v6kvrqdw3hgf9iqyav0nrazwmsk6261v-Platforms.drv'...
building '/nix/store/ijd8h8nna9z9fyr5wps2pazs1qpjqsz6-xcrun.drv'...
building '/nix/store/rr05pa73ahc5fj03k4yhg83k47h2xv5a-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/c4r3p8k2y0s6q1b6lwh96ps1747pk292-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/c4r3p8k2y0s6q1b6lwh96ps1747pk292-xcodebuild-0.1.2-pre
checking for references to /build in /nix/store/c4r3p8k2y0s6q1b6lwh96ps1747pk292-xcodebuild-0.1.2-pre...
/nix/store/c4r3p8k2y0s6q1b6lwh96ps1747pk292-xcodebuild-0.1.2-pre
```
