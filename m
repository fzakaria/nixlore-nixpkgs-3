From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 1.8 -> 1.12.1
Date: Wed, 07 Nov 2018 13:32:59 +0000
Message-ID: <49869.c436623574@nixpkgs.nixlore.dev>
In-Reply-To: <49869@nixpkgs.nixlore.dev>
References: <49869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49869#issuecomment-436623574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49869&attempt_id=0718044e-2b43-46af-a74e-487810195dd8)

Attempted: qbs

Partial log (click to expand)
```
shrinking /nix/store/qvgvzlp7fq76f9llh28zjdf06fq4v32z-qbs-1.12.1/bin/qbs-setup-android
shrinking /nix/store/qvgvzlp7fq76f9llh28zjdf06fq4v32z-qbs-1.12.1/bin/qbs-config-ui
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qvgvzlp7fq76f9llh28zjdf06fq4v32z-qbs-1.12.1/lib  /nix/store/qvgvzlp7fq76f9llh28zjdf06fq4v32z-qbs-1.12.1/libexec  /nix/store/qvgvzlp7fq76f9llh28zjdf06fq4v32z-qbs-1.12.1/bin
patching script interpreter paths in /nix/store/qvgvzlp7fq76f9llh28zjdf06fq4v32z-qbs-1.12.1
checking for references to /build in /nix/store/qvgvzlp7fq76f9llh28zjdf06fq4v32z-qbs-1.12.1...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/qvgvzlp7fq76f9llh28zjdf06fq4v32z-qbs-1.12.1
```
