From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found requirements aren't documented
Date: Wed, 02 Mar 2016 13:41:45 +0000
Message-ID: <12044.c191242196@nixpkgs.nixlore.dev>
In-Reply-To: <12044@nixpkgs.nixlore.dev>
References: <12044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12044#issuecomment-191242196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrolland: nix-channel adds pairs: URL and name that you choose independently. Currently `command-not-found` searches only for channel that you called `nixos` which is what you get on NixOS by default for the system channel.
