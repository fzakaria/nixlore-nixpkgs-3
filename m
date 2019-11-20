From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: use modify_system=true
Date: Wed, 20 Nov 2019 03:17:06 +0000
Message-ID: <71208.c555818215@nixpkgs.nixlore.dev>
In-Reply-To: <71208@nixpkgs.nixlore.dev>
References: <71208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71208#issuecomment-555818215
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah @jtojnar, I'm not sure if there's a best practice here.
Meaning, giving permissive functionality to users of a particular group `networkmanager` or just permit system users.
(and I can't remember from my polkit research if that was just wheel users)
