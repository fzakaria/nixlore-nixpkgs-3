From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC and Clang include paths missing
Date: Thu, 13 Aug 2015 09:13:18 +0000
Message-ID: <9230.c130587280@nixpkgs.nixlore.dev>
In-Reply-To: <9230@nixpkgs.nixlore.dev>
References: <9230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9230#issuecomment-130587280
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for quickly setting up oneshot environments, it's probably best to just call `nix-shell -p foo -p bar`; I'm not sure if there's a tutorial for that somewhere, but `man nix-shell` at least describes what it does.
