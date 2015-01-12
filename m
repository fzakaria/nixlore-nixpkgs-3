From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from a user account
Date: Mon, 12 Jan 2015 02:05:26 +0000
Message-ID: <5713.c69523355@nixpkgs.nixlore.dev>
In-Reply-To: <5713@nixpkgs.nixlore.dev>
References: <5713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5713#issuecomment-69523355
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are on NixOS, you must set `programs.zsh.enable = true` to generate the correct profile for zsh. The overall level of support for non-bash shells is poor, but I made sure for myself that zsh is working :)
