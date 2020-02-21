From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: reduce the closure size when using the executable
Date: Fri, 21 Feb 2020 12:10:45 +0000
Message-ID: <80644.c589627782@nixpkgs.nixlore.dev>
In-Reply-To: <80644@nixpkgs.nixlore.dev>
References: <80644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80644#issuecomment-589627782
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knl could it be that you were downloading all _build_ dependencies, so that the executable could be built by nix on your machine? It doesn't appear to be present in cache.nixos.org. 

Note: I've updated the [installation instructions](https://github.com/nmattia/niv#install) for using niv's cache.
