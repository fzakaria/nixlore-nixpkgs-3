From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is `nixUnstable` necessary to build Hydra?
Date: Sat, 03 Mar 2018 14:03:56 +0000
Message-ID: <36230.c370149709@nixpkgs.nixlore.dev>
In-Reply-To: <36230@nixpkgs.nixlore.dev>
References: <36230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36230#issuecomment-370149709
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Hydra is always using latest features of Nix as it sadly depends on Nix internals.
