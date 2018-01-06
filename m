From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix darwin build
Date: Sat, 06 Jan 2018 07:59:52 +0000
Message-ID: <33512.r87070290@nixpkgs.nixlore.dev>
In-Reply-To: <33512@nixpkgs.nixlore.dev>
References: <33512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33512#pullrequestreview-87070290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
140 wrapProgram /nix/store/8w21ij47b807byjgdb2f78zvarsczn2x-hook/nix-support/setup-hook
107 _callImplicitHook /nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup
124 _eval /nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup
51 runHook /nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup
1065 installPhase /nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup
1239 genericBuild /nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for ‘/nix/store/whlxdlp2fzjxckjc8qx7jrdfz75fwlrn-wordgrinder-0.7.1.drv’ failed with exit code 1
error: build of ‘/nix/store/whlxdlp2fzjxckjc8qx7jrdfz75fwlrn-wordgrinder-0.7.1.drv’ failed
```
