From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found requirements aren't documented
Date: Thu, 25 Feb 2016 11:39:35 +0000
Message-ID: <12044.c188745888@nixpkgs.nixlore.dev>
In-Reply-To: <12044@nixpkgs.nixlore.dev>
References: <12044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12044#issuecomment-188745888
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this doesn't work when `nix.nixPath` is declared as channel doesn't exist. Should `command-not-found` evaluate nix to get the path? cc @edolstra
