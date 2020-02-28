From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim install fails with missing libluv.so.1
Date: Fri, 28 Feb 2020 10:28:00 +0000
Message-ID: <81206.c592450864@nixpkgs.nixlore.dev>
In-Reply-To: <81206@nixpkgs.nixlore.dev>
References: <81206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81206#issuecomment-592450864
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting the luarocks bump doesn't work for me. That fix is also very surprising to me, since neovim broke (for me) after the latest nixos-unstable channel update.
