From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase 1.0.44
Date: Fri, 02 Mar 2018 21:11:37 +0000
Message-ID: <36154.c370053566@nixpkgs.nixlore.dev>
In-Reply-To: <36154@nixpkgs.nixlore.dev>
References: <36154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36154#issuecomment-370053566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36154&attempt_id=2d439c0c-3a00-40c4-aa93-56aaee9839b6)

Partial log (click to expand)
```
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/plgpvm50ywv1d4v40gvfyhcw408gd70j-keybase-1.0.44/share/go/src/github.com/keybase/client/shared/jenkins_test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/plgpvm50ywv1d4v40gvfyhcw408gd70j-keybase-1.0.44/share/go/src/github.com/keybase/client/shared/react-native/uploadApp.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/plgpvm50ywv1d4v40gvfyhcw408gd70j-keybase-1.0.44/share/go/src/github.com/keybase/client/shared/react-native/android/gradlew: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/plgpvm50ywv1d4v40gvfyhcw408gd70j-keybase-1.0.44/share/go/src/github.com/keybase/client/shared/react-native/gobuild.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/plgpvm50ywv1d4v40gvfyhcw408gd70j-keybase-1.0.44...
/nix/store/cq6qyzci88lmihc95sj90jmh8x6vdaf1-keybase-1.0.44-bin
/nix/store/szln4hnx3wi72kcfpl1gvy75padz8v5i-kbfs-1.0.44-bin
/nix/store/csa7aq4pc2k6mylljwjl20x2qvxipmdc-keybase-gui-1.0.44-20180223200436.9a9ccec79
```
