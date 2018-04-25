From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-gi Haskell package fails to build
Date: Wed, 25 Apr 2018 18:21:30 +0000
Message-ID: <37724.c384385711@nixpkgs.nixlore.dev>
In-Reply-To: <37724@nixpkgs.nixlore.dev>
References: <37724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37724#issuecomment-384385711
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `taffybar` in the most recent build:
https://hydra.nixos.org/job/nixpkgs/trunk/taffybar.x86_64-linux
This is quite unfortunate because the release of `taffybar` fix an annoying memory bug from the `1.0.1` release
