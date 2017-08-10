From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure has a hidden dependency on ssh
Date: Thu, 10 Aug 2017 12:40:07 +0000
Message-ID: <26973.c321539358@nixpkgs.nixlore.dev>
In-Reply-To: <26973@nixpkgs.nixlore.dev>
References: <26973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26973#issuecomment-321539358
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, for anyone blocked by this issue (as I was), I have made the following dirty wrapper around nix that adds `ssh` to the PATH of `nix-copy-closure`: https://github.com/Nadrieril/dotfiles/blob/67061b004fa5c3c1f7f498f200b9bddfb6bee11c/.config/nixpkgs/overlays/11-nix-wrapper.nix
