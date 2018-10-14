From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sun, 14 Oct 2018 18:24:16 +0000
Message-ID: <39125.c429649686@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-429649686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=1e4ca845-fc83-42a6-babf-59b6b396adc6)

Attempted: saga, saga_2_3_2

Partial log (click to expand)
```
shrinking /nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0/lib/libsaga_api-6.3.0.so
shrinking /nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0/bin/saga_gui
shrinking /nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0/bin/saga_cmd
gzipping man pages under /nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0/lib  /nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0/bin
patching script interpreter paths in /nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0
checking for references to /build in /nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0...
/nix/store/21q1s0gi12p6xwidp59mfvfr0sr96ifk-saga-6.3.0
/nix/store/6wpj8scb3ca0l64rdrrir18mhfkc2jpn-saga-2.3.2
```
