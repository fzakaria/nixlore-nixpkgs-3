From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks can't be run/installed without org.freedesktop.Accounts interface
Date: Fri, 28 Feb 2020 11:49:01 +0000
Message-ID: <81284.c592479775@nixpkgs.nixlore.dev>
In-Reply-To: <81284@nixpkgs.nixlore.dev>
References: <81284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81284#issuecomment-592479775
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @jtojnar @hedning 

If it's true that you actually do need AccountsService for flatpak, we can just enable it in the module.
