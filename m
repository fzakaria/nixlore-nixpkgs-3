From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.44 -> 2.0.0
Date: Sat, 09 Jun 2018 20:36:20 +0000
Message-ID: <41695.c395996880@nixpkgs.nixlore.dev>
In-Reply-To: <41695@nixpkgs.nixlore.dev>
References: <41695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41695#issuecomment-395996880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41695&attempt_id=a5b18f32-55fc-4eb7-9806-c1980d040fd2)

Attempted: keybase

Partial log (click to expand)
```
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/nkq4c4azw6k2akskzv8n39p1vg15mca4-keybase-2.0.0/share/go/src/github.com/keybase/client/shared/jenkins_test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/nkq4c4azw6k2akskzv8n39p1vg15mca4-keybase-2.0.0/share/go/src/github.com/keybase/client/shared/react-native/android/gradlew: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/nkq4c4azw6k2akskzv8n39p1vg15mca4-keybase-2.0.0/share/go/src/github.com/keybase/client/shared/react-native/gobuild.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/nkq4c4azw6k2akskzv8n39p1vg15mca4-keybase-2.0.0/share/go/src/github.com/keybase/client/shared/react-native/packageAndBuild.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/nkq4c4azw6k2akskzv8n39p1vg15mca4-keybase-2.0.0/share/go/src/github.com/keybase/client/shared/react-native/uploadApp.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/fap413d1q2zwr4671h7fxs02dkfvkb28-keybase-2.0.0-bin
```
