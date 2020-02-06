From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux is broken
Date: Thu, 06 Feb 2020 22:51:48 +0000
Message-ID: <79304.c583150283@nixpkgs.nixlore.dev>
In-Reply-To: <79304@nixpkgs.nixlore.dev>
References: <79304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79304#issuecomment-583150283
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

going to plug @timokau https://discourse.nixos.org/t/nix-bisect-bisect-nix-builds/5584 :grin: 

At a glance I don't see rysyslog having any relation, and likely if the tests are flakey enough bisecting can't give reliable results.
