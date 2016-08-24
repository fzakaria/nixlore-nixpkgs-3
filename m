From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt icons do not appear
Date: Wed, 24 Aug 2016 20:50:54 +0000
Message-ID: <17964.c242203733@nixpkgs.nixlore.dev>
In-Reply-To: <17964@nixpkgs.nixlore.dev>
References: <17964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17964#issuecomment-242203733
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The play/stop/etc. icons on openshot don't show up for. @tohl, do they
> show up for you?

You are right, they dont show for me now.

This works:

nix-build '<nixpkgs>' -A openshot-qt -I nixpkgs=https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz

Does it also work for you?

Tomas
