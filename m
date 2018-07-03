From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask doesn't work with nix-shell
Date: Tue, 03 Jul 2018 20:36:49 +0000
Message-ID: <42924.c402284898@nixpkgs.nixlore.dev>
In-Reply-To: <42924@nixpkgs.nixlore.dev>
References: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-402284898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should probably use `python36.withPackages`: https://nixos.org/nixpkgs/manual/#using-python
