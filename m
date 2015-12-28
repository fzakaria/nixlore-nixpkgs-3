From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxml header files location problem
Date: Mon, 28 Dec 2015 07:24:38 +0000
Message-ID: <11993.c167498652@nixpkgs.nixlore.dev>
In-Reply-To: <11993@nixpkgs.nixlore.dev>
References: <11993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11993#issuecomment-167498652
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better to use `pkgconfig`. So either install it or do `nix-shell -p libxml2` before using virtualenv
