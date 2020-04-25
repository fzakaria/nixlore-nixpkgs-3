From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: make autoLogin options independent of DM type
Date: Sat, 25 Apr 2020 02:08:55 +0000
Message-ID: <85065.c619303491@nixpkgs.nixlore.dev>
In-Reply-To: <85065@nixpkgs.nixlore.dev>
References: <85065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85065#issuecomment-619303491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've updated the manual (before it didn't build) and added a release note.
As a result of needing to fix the manual, I had to change `autoLogin` to a submodule.
