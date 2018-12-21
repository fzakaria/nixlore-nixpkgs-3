From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses.nasa13: mark as free
Date: Fri, 21 Dec 2018 17:34:46 +0000
Message-ID: <52629.c449450528@nixpkgs.nixlore.dev>
In-Reply-To: <52629@nixpkgs.nixlore.dev>
References: <52629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52629#issuecomment-449450528
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think "free" in licenses.nix means "redistributable" (specifically "Hydra can redistribute") and is not strictly equivalent to "free" of the FSF definition. See https://github.com/NixOS/nixpkgs/issues/18557 https://github.com/NixOS/nixpkgs/issues/20256

> Unfree package that cannot be redistributed. You can build it yourself, but you cannot redistribute the output of the derivation. Thus it cannot be included in the Nixpkgs channel. 
> https://nixos.org/nixpkgs/manual/#sec-meta-license
