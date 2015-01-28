From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: better support for customization of CXXFLAGS and debugging
Date: Wed, 28 Jan 2015 21:47:43 +0000
Message-ID: <6033.c71923312@nixpkgs.nixlore.dev>
In-Reply-To: <6033@nixpkgs.nixlore.dev>
References: <6033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6033#issuecomment-71923312
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what it's like in linux land, but on Mac OS, debug builds produce separate .dSYM packages of DWARF info. In a nix + Mac OS world, those DWARF files could be in a separate output of a derivation, so they could be GC'd independently.
