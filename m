From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-environment: fix variable substitution
Date: Wed, 02 Oct 2019 01:21:03 +0000
Message-ID: <70137.c537295256@nixpkgs.nixlore.dev>
In-Reply-To: <70137@nixpkgs.nixlore.dev>
References: <70137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70137#issuecomment-537295256
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, although we're doing something a bit weird here in matching up normal environment variables and `PAM_ITEMS`. I'm not sure that there are many things which have sensible interpretations as environment variables and also as `PAM_ITEMS`. We could try and replace all other environment variables with `${VAR}`, but I'm not confident in writing something that will match all environment variable dereferences sweat_smile

Right, so it was only a suggestion for maybe someone else in the future to maybe notice :smile: 

Thanks again for fixing this :+1:
