From: "aljce" <aljce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-zip not found in nix-prefetch-scripts on macos
Date: Mon, 27 Feb 2017 14:17:57 +0000
Message-ID: <23230.c282732628@nixpkgs.nixlore.dev>
In-Reply-To: <23230@nixpkgs.nixlore.dev>
References: <23230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23230#issuecomment-282732628
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The problem is cabal2nix has not caught up, when I try to run cabal2nix I get this error:
```bash
bash-3.2$ cabal2nix https://github.com/mckeankylej/chronos.git > chronos.nix
cabal2nix: nix-prefetch-zip: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
```
Is there some way I could get nix-prefetch-zip in the mean time?
