From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which package provides file "foo"
Date: Wed, 19 Feb 2014 15:13:01 +0000
Message-ID: <1751.c35508369@nixpkgs.nixlore.dev>
In-Reply-To: <1751@nixpkgs.nixlore.dev>
References: <1751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1751#issuecomment-35508369
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yes, it would be very useful if `command-not-found` also worked for arbitrary files.

Src: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bash/command-not-found.nix

Which uses a file at: /nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite
