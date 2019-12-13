From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: default to withGnome
Date: Fri, 13 Dec 2019 21:17:15 +0000
Message-ID: <75583.c565611607@nixpkgs.nixlore.dev>
In-Reply-To: <75583@nixpkgs.nixlore.dev>
References: <75583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75583#issuecomment-565611607
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I discovered that all of the networkmanager plugins default to withGnome, and you can't even override them in the nixos module anymore. I don't really see much point to turn this off. We have `gnome3.` attrs for these things, but I think they should be there.
