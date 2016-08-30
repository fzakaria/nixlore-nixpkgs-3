From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-node-package.nix takes excessive amount of time
Date: Tue, 30 Aug 2016 15:44:11 +0000
Message-ID: <18090.c243484107@nixpkgs.nixlore.dev>
In-Reply-To: <18090@nixpkgs.nixlore.dev>
References: <18090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18090#issuecomment-243484107
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some deep magic in `pkgs/development/web/nodejs/build-node-package.nix`.

So hopefully https://github.com/NixOS/nixpkgs/pull/16886 will yield https://github.com/NixOS/nixpkgs/issues/14532
