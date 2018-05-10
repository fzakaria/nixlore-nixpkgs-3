From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slang: 2.3.1a -> 2.3.2
Date: Thu, 10 May 2018 05:52:16 +0000
Message-ID: <40274.c387959247@nixpkgs.nixlore.dev>
In-Reply-To: <40274@nixpkgs.nixlore.dev>
References: <40274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40274#issuecomment-387959247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40274&attempt_id=66f8b4fe-87f2-4849-82c9-6310fa99f9b2)

Attempted: mc, slang

Partial log (click to expand)
```
/nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20/libexec/mc/extfs.d/u7z: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20/libexec/mc/extfs.d/trpm: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20/libexec/mc/extfs.d/rpm: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20/libexec/mc/extfs.d/patchsetfs: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20/libexec/mc/extfs.d/gitfs+: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20/libexec/mc/extfs.d/changesetfs: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20/libexec/mc/extfs.d/bpp: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20...
/nix/store/v2zhpsmkm4lhr1xigwkmlbzmyhk7xkj3-mc-4.8.20
/nix/store/wqdxgm4rahvnxaac8jc1i31wysg0fazm-slang-2.3.2
```
