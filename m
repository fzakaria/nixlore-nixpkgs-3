From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MenuLibre
Date: Thu, 09 Jul 2020 09:40:43 +0000
Message-ID: <84652.c656025243@nixpkgs.nixlore.dev>
In-Reply-To: <84652@nixpkgs.nixlore.dev>
References: <84652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84652#issuecomment-656025243
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a module helper function [make-desktopitem](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/make-desktopitem/default.nix) that can generate `.desktop` files. Not as easy to use as menulibre of course, but reproducible.
