From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-editors: 2018.2 -> 2018.3
Date: Tue, 27 Nov 2018 14:05:05 +0000
Message-ID: <51108.c442069544@nixpkgs.nixlore.dev>
In-Reply-To: <51108@nixpkgs.nixlore.dev>
References: <51108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51108#issuecomment-442069544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51108&attempt_id=9b2a00ad-911f-4ca8-b4c9-f88cfd81b3b7)

Attempted: jetbrains.idea-community

Partial log (click to expand)
```
/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3/idea-community-2018.3/plugins/Kotlin/kotlinc/bin/kotlinc-jvm: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3/idea-community-2018.3/plugins/Kotlin/kotlinc/bin/kotlinc: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3/idea-community-2018.3/plugins/Kotlin/kotlinc/bin/kotlin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3/idea-community-2018.3/bin/format.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3/idea-community-2018.3/bin/idea.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3/idea-community-2018.3/bin/inspect.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3...
cannot link '/nix/store/.links/1ld7a90hjndzdsx2zzinj5ghrk7ybqfis27zn6z11bvx3g0wrjfc' to '/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3/idea-community-2018.3/plugins/android/lib/layoutlib/data/fonts/NotoNaskhArabic-Bold.ttf': No space left on device
cannot link '/nix/store/.links/0bcs7z9jy64m9l1riq0wkqac8jlfv5hqj9q1gx6sj1i9z54qdby7' to '/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3/idea-community-2018.3/plugins/android/lib/sdklib.jar': No space left on device
/nix/store/qb17020mfwwipd9w1nz94ry4kjh5gadi-idea-community-2018.3
```
