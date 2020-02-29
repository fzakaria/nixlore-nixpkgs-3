From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Sat, 29 Feb 2020 03:57:38 +0000
Message-ID: <81327.c592853844@nixpkgs.nixlore.dev>
In-Reply-To: <81327@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#issuecomment-592853844
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you've removed plymouth conflicts :+1:  I don't think conflicts work correctly in NixOS because there's bugs in our activation scripts.
 
It caused us serious headaches https://github.com/NixOS/nixpkgs/pull/71065 https://github.com/NixOS/nixpkgs/pull/71061
