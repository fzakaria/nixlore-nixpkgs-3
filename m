From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ssb: add build dependency
Date: Tue, 30 Oct 2018 18:24:26 +0000
Message-ID: <49473.c434416044@nixpkgs.nixlore.dev>
In-Reply-To: <49473@nixpkgs.nixlore.dev>
References: <49473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49473#issuecomment-434416044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49473&attempt_id=97c6b863-a8be-48ea-a579-d4561160fe1b)

Attempted: nodePackages.git-ssb

Partial log (click to expand)
```
shrinking /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6/lib/node_modules/git-ssb/node_modules/sodium-native/prebuilds/linux-x64/electron-48.node
shrinking /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6/lib/node_modules/git-ssb/node_modules/sodium-native/prebuilds/linux-x64/electron-50.node
shrinking /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6/lib/node_modules/git-ssb/node_modules/sodium-native/prebuilds/linux-x64/electron-64.node
shrinking /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6/lib/node_modules/git-ssb/node_modules/sodium-native/prebuilds/linux-x64/node-47.node
shrinking /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6/lib/node_modules/git-ssb/node_modules/sodium-native/prebuilds/linux-x64/electron-57.node
shrinking /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6/lib/node_modules/git-ssb/node_modules/sodium-native/prebuilds/linux-x64/electron-53.node
shrinking /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6/lib/node_modules/git-ssb/node_modules/sodium-native/prebuilds/linux-x64/electron-54.node
patching script interpreter paths in /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6
checking for references to /build in /nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6...
/nix/store/jbpgxg3j3b5wq1qap64rzamwi5lk7r7f-node-git-ssb-2.3.6
```
