From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcbuild refactor
Date: Mon, 09 Jul 2018 15:47:24 +0000
Message-ID: <43256.c403525726@nixpkgs.nixlore.dev>
In-Reply-To: <43256@nixpkgs.nixlore.dev>
References: <43256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43256#issuecomment-403525726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43256&attempt_id=d7854ff4-70b3-4611-b860-6b0576efb637)

Attempted: xcbuild

Partial log (click to expand)
```
building '/nix/store/2mkpn4b2xlv8ka5irfy7z2yizqvjhb11-SDKs.drv'...
building '/nix/store/s597d30001q8plycprlgzzdwqqdwhws0-version.plist.drv'...
building '/nix/store/kaxz24y97c65mi8r8nnqysyp7gjg00q7-xcode-select.drv'...
building '/nix/store/yls4jpsx0ijwpc3cac10j54vxdc8inil-Platforms.drv'...
building '/nix/store/lx15lna7s90ak2zj237ll14g6fs4vxrq-xcrun.drv'...
building '/nix/store/cya0kqsx1b96xh4jh18mms4r36bws26w-xcodebuild-0.1.2-pre.drv'...
patching script interpreter paths in /nix/store/7qq00xrh2ncj0aix75p39akdvi8fdvnc-xcodebuild-0.1.2-pre
/nix/store/7qq00xrh2ncj0aix75p39akdvi8fdvnc-xcodebuild-0.1.2-pre/bin/xcode-select: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/7qq00xrh2ncj0aix75p39akdvi8fdvnc-xcodebuild-0.1.2-pre/bin/xcrun: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/7qq00xrh2ncj0aix75p39akdvi8fdvnc-xcodebuild-0.1.2-pre
```
