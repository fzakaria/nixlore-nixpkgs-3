From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Sat, 24 Mar 2018 19:40:58 +0000
Message-ID: <30429.c375919384@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-375919384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=2500d8ad-c79e-4e89-97c9-cdc7084147f7)

Attempted: gpgme

The following builds were skipped because they don't evaluate on x86_64-darwin: alot

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/akiwdsbny6qk0dww3inwxx7dz9853i8n-gpgme-1.10.0/lib
patching script interpreter paths in /nix/store/akiwdsbny6qk0dww3inwxx7dz9853i8n-gpgme-1.10.0
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wiyfc23yaz7fhnzxyqiswwjyq8kglyz9-gpgme-1.10.0-dev/lib  /nix/store/wiyfc23yaz7fhnzxyqiswwjyq8kglyz9-gpgme-1.10.0-dev/bin
patching script interpreter paths in /nix/store/wiyfc23yaz7fhnzxyqiswwjyq8kglyz9-gpgme-1.10.0-dev
/nix/store/wiyfc23yaz7fhnzxyqiswwjyq8kglyz9-gpgme-1.10.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0fxwndpkffnssk23syskklk9gvpkpjmi-gpgme-1.10.0-info
/nix/store/akiwdsbny6qk0dww3inwxx7dz9853i8n-gpgme-1.10.0
```
