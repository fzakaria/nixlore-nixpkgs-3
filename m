From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee starts xorg with log file in nix store
Date: Wed, 09 Dec 2015 17:23:09 +0000
Message-ID: <11530.c163330796@nixpkgs.nixlore.dev>
In-Reply-To: <11530@nixpkgs.nixlore.dev>
References: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530#issuecomment-163330796
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You wouldn't be able to install things from `nix-shell`, even with `sudo`. If the patches got applied they should have been applied with `nix-build` too. I think I need to add more debugging information in the patch -- stay tuned.
