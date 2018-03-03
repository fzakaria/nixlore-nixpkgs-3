From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] Add skim and its vim plugin
Date: Sat, 03 Mar 2018 15:29:09 +0000
Message-ID: <33561.c370155725@nixpkgs.nixlore.dev>
In-Reply-To: <33561@nixpkgs.nixlore.dev>
References: <33561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33561#issuecomment-370155725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33561&attempt_id=278188f9-d4d4-4493-9111-bc469a903499)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkrwn0lnfr0s7xmi6rpy8bar48290lpp-skim-0.3.2/bin
patching script interpreter paths in /nix/store/rkrwn0lnfr0s7xmi6rpy8bar48290lpp-skim-0.3.2
/nix/store/rkrwn0lnfr0s7xmi6rpy8bar48290lpp-skim-0.3.2/bin/sk-share: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/rkrwn0lnfr0s7xmi6rpy8bar48290lpp-skim-0.3.2/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/z2b98nl84pvwqq7lrkwjz1w0679r1mx4-skim-0.3.2-vim
/nix/store/rkrwn0lnfr0s7xmi6rpy8bar48290lpp-skim-0.3.2
```
