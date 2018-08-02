From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should nixos-rebuild switch --upgrade update all channels?
Date: Thu, 02 Aug 2018 15:56:59 +0000
Message-ID: <44360.c409977172@nixpkgs.nixlore.dev>
In-Reply-To: <44360@nixpkgs.nixlore.dev>
References: <44360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44360#issuecomment-409977172
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the upgrade code has functionality for auto-upgrading other channels, but only if a `.update-on-nixos-rebuild` file exists in the channel.

It might be better to add a nixos option or nix-channel flag (--add --update-on-rebuild) to make it easier to add and manage that file for channels instead of changing the default behavior.
