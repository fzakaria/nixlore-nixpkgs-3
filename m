From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostinato: 0.8 -> 0.9
Date: Wed, 28 Feb 2018 02:45:58 +0000
Message-ID: <35944.c369102796@nixpkgs.nixlore.dev>
In-Reply-To: <35944@nixpkgs.nixlore.dev>
References: <35944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35944#issuecomment-369102796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35944&attempt_id=cfaf164e-16f9-4baf-abf0-adc75afee639)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k19kx1lh4211srqcgnrwq7yfkvqclf9m-ostinato-0.9
shrinking /nix/store/k19kx1lh4211srqcgnrwq7yfkvqclf9m-ostinato-0.9/bin/ostinato
shrinking /nix/store/k19kx1lh4211srqcgnrwq7yfkvqclf9m-ostinato-0.9/bin/drone
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k19kx1lh4211srqcgnrwq7yfkvqclf9m-ostinato-0.9/bin 
patching script interpreter paths in /nix/store/k19kx1lh4211srqcgnrwq7yfkvqclf9m-ostinato-0.9
checking for references to /tmp/nix-build-ostinato-0.9.drv-0 in /nix/store/k19kx1lh4211srqcgnrwq7yfkvqclf9m-ostinato-0.9...
/nix/store/k19kx1lh4211srqcgnrwq7yfkvqclf9m-ostinato-0.9
```
