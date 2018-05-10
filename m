From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.1 -> 0.9.2
Date: Thu, 10 May 2018 09:56:29 +0000
Message-ID: <40281.c388009146@nixpkgs.nixlore.dev>
In-Reply-To: <40281@nixpkgs.nixlore.dev>
References: <40281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40281#issuecomment-388009146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40281&attempt_id=5a1cfa82-a690-4771-92b7-c09664238b8c)

Attempted: joker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2pfp1icmiwp8kixpf9rpbz333mj95714-joker-0.9.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2pfp1icmiwp8kixpf9rpbz333mj95714-joker-0.9.2
/nix/store/2pfp1icmiwp8kixpf9rpbz333mj95714-joker-0.9.2/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/2pfp1icmiwp8kixpf9rpbz333mj95714-joker-0.9.2/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/2pfp1icmiwp8kixpf9rpbz333mj95714-joker-0.9.2/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/2pfp1icmiwp8kixpf9rpbz333mj95714-joker-0.9.2/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/2pfp1icmiwp8kixpf9rpbz333mj95714-joker-0.9.2/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/2pfp1icmiwp8kixpf9rpbz333mj95714-joker-0.9.2...
/nix/store/8hkylc30cwwghs7nbnjvrssdgbqhwf6w-joker-0.9.2-bin
```
