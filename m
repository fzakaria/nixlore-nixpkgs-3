From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Fri, 21 Feb 2020 10:55:59 +0000
Message-ID: <80702.c589604410@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-589604410
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have this set? https://github.com/Mic92/dotfiles/blob/master/nixos/modules/intel-graphics.nix#L5 We also have https://github.com/NixOS/nixos-hardware/ which might help getting opengl to work for some devices.
