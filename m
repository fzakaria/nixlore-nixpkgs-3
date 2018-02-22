From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Thu, 22 Feb 2018 21:45:05 +0000
Message-ID: <24717.c367832805@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-367832805
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does `nix-env -iA nixpkgs.tmux.man` not work? If I run that, it just installs tmux-2.6, and I still don't have manpages. (the `buildEnv` expression works, but a) it's awkward to replicate for other packages, and b) it's unclear to me if nix will tell me about any available updates to `tmux`, since it doesn't list the original `tmux` package as installed).
