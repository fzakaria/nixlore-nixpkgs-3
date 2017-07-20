From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Harden stdenv in two misc ways
Date: Thu, 20 Jul 2017 19:50:06 +0000
Message-ID: <27215.c316811031@nixpkgs.nixlore.dev>
In-Reply-To: <27215@nixpkgs.nixlore.dev>
References: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215#issuecomment-316811031
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I get it, but this also means that the default nix install on CentOS is now broken too (this change made it out into the nixpkgs-unstable channel). ~~I'd bet Ubuntu is as well~~ [just tested, it's fine, but CentOS is still b0rked].
