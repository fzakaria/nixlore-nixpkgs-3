From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge performance regression in NixOS evaluation
Date: Wed, 29 Jul 2015 10:25:52 +0000
Message-ID: <8152.c125913710@nixpkgs.nixlore.dev>
In-Reply-To: <8152@nixpkgs.nixlore.dev>
References: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-125913710
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, since performance is now within 10% or so of 14.12:
![user-time](https://cloud.githubusercontent.com/assets/1148549/8955422/de19be2c-35ec-11e5-8966-1cd567396a58.png)
(That using Nix 1.10 BTW, which has some new builtins to speed up Nixpkgs/NixOS).
