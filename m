From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Document stdlib
Date: Sun, 28 Feb 2016 15:20:56 +0000
Message-ID: <13546.c189891326@nixpkgs.nixlore.dev>
In-Reply-To: <13546@nixpkgs.nixlore.dev>
References: <13546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13546#issuecomment-189891326
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are builtin functions, so we already document them in a different place. http://nixos.org/nix/manual/#ssec-builtins

IMO we should:
- have a common list of functions from `lib.*` and `builtins.*`, with their description, and organized into sections (we have lib/_section_.nix);
- keep the descriptions next to the implementation and extract documentation from there. (We already have outdated docs of some builtins. I would hope this should improve the situation over the long term.)
