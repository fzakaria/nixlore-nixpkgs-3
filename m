From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Sat, 13 Dec 2014 01:36:44 +0000
Message-ID: <5246.c66859689@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66859689
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c yeah this is only one use case, this is not such an easy problem. I guess separate service definitions for user services could be a solution, but well then we are already talking about service abstraction layer.
I think sepparation is needed, so people will have clear idea what they are dealing with and know limits when writing services, currently everyone is "happy" with systemd, but on the other hand are using my https://github.com/kiberpipa/nix-rehash user services, which i'm not willing to support in such hackish way.

**Honestly i'm quite limited with systemd, because i can't write services for other process managers and it hurts everytime i write service i could use elsewhere (user services, docker, osx,..).**

I'm still waiting for response @lethalman @wmertens @edolstra @rbvermaa @nbp @iElectric? I would like to solve this so i could continue develop nix user services and docker services.
