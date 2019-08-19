From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 07:42:58 +0000
Message-ID: <66762.c522452339@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522452339
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Another great use case for this would distributing minimal  docker images as well. I would love to use nix to package docker images  as it's much more composable than docker files.
> 
> Would you use a python without tls support in a docker container? I would quickly run into problems when communicating with external services.

It really depends on your usecase, whether that version of python is doing the actual ssl communication, or if it's just a helper script.
