From: "Mazurel" <Mazurel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: Matlab
Date: Thu, 21 Oct 2021 17:00:19 +0000
Message-ID: <56887.c948810619@nixpkgs.nixlore.dev>
In-Reply-To: <56887@nixpkgs.nixlore.dev>
References: <56887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56887#issuecomment-948810619
X-GitHub-Login: Mazurel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not possible/really inconvenient to package Matlab directly into nixpkgs, but it can be run pretty easily on NixOS. Just use [Doron Behar's nix-matlab](https://gitlab.com/doronbehar/nix-matlab), which makes the whole process dead simple. I have also made a short [NixOS wiki article about Matlab](https://nixos.wiki/wiki/Matlab), mainly for discoverability purpose and for documenting fixes for minor issues.
