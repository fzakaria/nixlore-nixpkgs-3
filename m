From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.ova build fails on Hydra
Date: Sat, 20 May 2017 19:15:10 +0000
Message-ID: <25901.c302892944@nixpkgs.nixlore.dev>
In-Reply-To: <25901@nixpkgs.nixlore.dev>
References: <25901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25901#issuecomment-302892944
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the line from nix giving the error:

https://github.com/NixOS/nix/blob/62d476c7ee5dbb79fb435895e0cda3fac8f53ba3/src/libstore/local-store.cc#L89

It's definitely related to NixOS/nix@eba840c8a13b465ace90172ff76a0db2899ab11b.
