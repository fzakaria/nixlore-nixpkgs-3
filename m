From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: Print the outPath of derivation for option values.
Date: Sat, 20 Dec 2014 21:42:11 +0000
Message-ID: <5405.c67750849@nixpkgs.nixlore.dev>
In-Reply-To: <5405@nixpkgs.nixlore.dev>
References: <5405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5405#issuecomment-67750849
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp two more little things: Shouldn't you use `<nixpkgs/nixos>` instead of `<nixos>` (I thought that was being deprecated, might as well do it now that you're touching it), and instead of your dump code, maybe you could use `lib.showVal` (https://github.com/NixOS/nixpkgs/blob/eeac1e70aa880e3aec8742aad1590582d454b8ae/lib/debug.nix#L25) (not sure if that works in this case)?
