From: "smolck" <smolck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libgccjit (for trying gccemacs)
Date: Sat, 29 Feb 2020 18:41:36 +0000
Message-ID: <75288.c592980476@nixpkgs.nixlore.dev>
In-Reply-To: <75288@nixpkgs.nixlore.dev>
References: <75288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75288#issuecomment-592980476
X-GitHub-Login: smolck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple While testing your package for `libgccgit` in https://github.com/bhipple/dotfiles/blob/master/config/nixpkgs/overlays/spacemacs.nix, a problem occurred during the compilation where it complained about there being no `/usr/include` directory, and exited the compilation. Potentially we could fix this with a patch? Not sure where that would need to go though if so.
