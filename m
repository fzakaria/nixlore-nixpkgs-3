From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Get rid off `crossAttrs`, and `makeStdenvCross`
Date: Wed, 25 Jul 2018 01:30:09 +0000
Message-ID: <44068.c407603514@nixpkgs.nixlore.dev>
In-Reply-To: <44068@nixpkgs.nixlore.dev>
References: <44068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44068#issuecomment-407603514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44068&attempt_id=c531b0d1-5223-4ea5-8a2c-cf7157b26540)

Attempted: flex, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: elfutils

Partial log (click to expand)
```
b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.25 MiB download, 1.12 MiB unpacked):
  /nix/store/k43kp4g5v6czq1jap9qrvz1rakg33sk6-flex-2.6.4
copying path '/nix/store/k43kp4g5v6czq1jap9qrvz1rakg33sk6-flex-2.6.4' from 'https://cache.nixos.org'...
/nix/store/k43kp4g5v6czq1jap9qrvz1rakg33sk6-flex-2.6.4
/nix/store/ffxfrqynir083mrmgdjlcs5yaikpmhl1-stdenv-darwin
```
