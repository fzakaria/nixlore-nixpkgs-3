From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase: 1.0.39 -> 1.0.40
Date: Tue, 30 Jan 2018 18:12:26 +0000
Message-ID: <34395.r92664747@nixpkgs.nixlore.dev>
In-Reply-To: <34395@nixpkgs.nixlore.dev>
References: <34395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34395#pullrequestreview-92664747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34395)

Partial log (click to expand)
```
/nix/store/zxb5rcppdnibgsmqjwbpqlh40w5xdhi7-keybase-1.0.40/share/go/src/github.com/keybase/client/packaging/github/kbfs.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/zxb5rcppdnibgsmqjwbpqlh40w5xdhi7-keybase-1.0.40/share/go/src/github.com/keybase/client/packaging/github/keybase.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/zxb5rcppdnibgsmqjwbpqlh40w5xdhi7-keybase-1.0.40/share/go/src/github.com/keybase/client/packaging/check_status_and_pull.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/zxb5rcppdnibgsmqjwbpqlh40w5xdhi7-keybase-1.0.40/share/go/src/github.com/keybase/client/packaging/ios/build_and_publish.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/zxb5rcppdnibgsmqjwbpqlh40w5xdhi7-keybase-1.0.40/share/go/src/github.com/keybase/client/packaging/slack/send.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/zxb5rcppdnibgsmqjwbpqlh40w5xdhi7-keybase-1.0.40/share/go/src/github.com/keybase/client/packaging/brew/brew.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-keybase-1.0.40.drv-0 in /nix/store/zxb5rcppdnibgsmqjwbpqlh40w5xdhi7-keybase-1.0.40...
/nix/store/c4q38vbbaqvr9xgf4dkkb0rkkcry656v-keybase-1.0.40-bin
/nix/store/hsn2bvxif1yw0rx7b0h1qn6m89ajcknf-keybase-gui-1.0.40-20180127033950.76a4b90c9
/nix/store/5c0p3qkpw9wrifmj6crp611h80hidrjj-kbfs-1.0.40-bin
```
