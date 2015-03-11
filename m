From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support `nixos-install -j 4`
Date: Wed, 11 Mar 2015 11:23:19 +0000
Message-ID: <6755.c78245761@nixpkgs.nixlore.dev>
In-Reply-To: <6755@nixpkgs.nixlore.dev>
References: <6755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6755#issuecomment-78245761
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably best to generalize `extraBuildFlags` so anything can be passed to `nix-env`
