From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.1
Date: Wed, 17 Oct 2018 15:33:34 +0000
Message-ID: <48631.c430677151@nixpkgs.nixlore.dev>
In-Reply-To: <48631@nixpkgs.nixlore.dev>
References: <48631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48631#issuecomment-430677151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48631&attempt_id=9cc40b32-efd7-4ffe-a0e6-5b84fc8a13f6)

Attempted: grafana

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ha549n19gpig4w0y7i2ynly2qhi42n4l-grafana-5.3.1-bin
shrinking /nix/store/ha549n19gpig4w0y7i2ynly2qhi42n4l-grafana-5.3.1-bin/bin/build
shrinking /nix/store/ha549n19gpig4w0y7i2ynly2qhi42n4l-grafana-5.3.1-bin/bin/grafana-cli
shrinking /nix/store/ha549n19gpig4w0y7i2ynly2qhi42n4l-grafana-5.3.1-bin/bin/grafana-server
shrinking /nix/store/ha549n19gpig4w0y7i2ynly2qhi42n4l-grafana-5.3.1-bin/bin/release_publisher
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ha549n19gpig4w0y7i2ynly2qhi42n4l-grafana-5.3.1-bin/bin
patching script interpreter paths in /nix/store/ha549n19gpig4w0y7i2ynly2qhi42n4l-grafana-5.3.1-bin
checking for references to /build in /nix/store/ha549n19gpig4w0y7i2ynly2qhi42n4l-grafana-5.3.1-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
```
