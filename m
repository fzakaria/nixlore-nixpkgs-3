From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.41.3
Date: Wed, 05 Jun 2019 04:24:54 +0000
Message-ID: <62536.c498933517@nixpkgs.nixlore.dev>
In-Reply-To: <62536@nixpkgs.nixlore.dev>
References: <62536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62536#issuecomment-498933517
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell we don't accept packages using `pypi2nix` in nixpkgs.
Perhaps you could complete https://github.com/NixOS/nixpkgs/pull/54530 which uses `buildPython*`.

> nixpkgs manual on python packaging
> https://nixos.org/nixpkgs/manual/#python
