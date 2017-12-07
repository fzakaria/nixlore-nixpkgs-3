From: "tomster" <tomster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chefdk: 2.3.4 -> 2.4.17
Date: Thu, 07 Dec 2017 16:00:56 +0000
Message-ID: <32412.c350011660@nixpkgs.nixlore.dev>
In-Reply-To: <32412@nixpkgs.nixlore.dev>
References: <32412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32412#issuecomment-350011660
X-GitHub-Login: tomster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i built this using the instructions in `default.nix` (`nix-shell -p bundix -p gcc -p libxml2 -p zlib --run "bundix -mdl"`) and then activated a nix-shell using my local nixpkgs clone and successfully ran a kitchen test suite that relies on this newer version. that was basically my testing....
