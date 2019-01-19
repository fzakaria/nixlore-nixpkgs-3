From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Sat, 19 Jan 2019 14:21:24 +0000
Message-ID: <21860.c455784375@nixpkgs.nixlore.dev>
In-Reply-To: <21860@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#issuecomment-455784375
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > And I'm thinking having this couldn't possibly be much worse that what's already going on
> 
> That is very true.
> 
> I'm guessing the only thing to look out for is the `enableEcryptfs`, we might need to add that back in. Though I don't know if it currently works, or if it's used a lot.
> 
> I'll try to get a PR going soon crossed_fingers

I agree, as the our experience has been degraded for a while and these pieces have remained relatively the same.

Also I think this probably should be adapted slightly since we have https://github.com/NixOS/nixpkgs/pull/30686
