From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Ghcjs 8.2 & 8.4
Date: Sun, 03 Jun 2018 09:32:42 +0000
Message-ID: <40392.c394149288@nixpkgs.nixlore.dev>
In-Reply-To: <40392@nixpkgs.nixlore.dev>
References: <40392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40392#issuecomment-394149288
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco, neither of these builds has ever succeeded on Hydra:

 - https://hydra.nixos.org/job/nixpkgs/haskell-updates/haskell.compiler.ghcjs84.x86_64-linux
 - https://hydra.nixos.org/job/nixpkgs/haskell-updates/haskell.compiler.ghcjs82.x86_64-linux

Can you please take a look at these issues? If the  package does not build, then we should have this code in Nixpkgs and I'm inclined to revert these changes if that state does not change.
