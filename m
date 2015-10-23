From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackmix: add to nixpkgs
Date: Fri, 23 Oct 2015 10:22:03 +0000
Message-ID: <10152.c150536810@nixpkgs.nixlore.dev>
In-Reply-To: <10152@nixpkgs.nixlore.dev>
References: <10152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10152#issuecomment-150536810
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @lethalman,

I checked again and found that with jack2, its actually lash including the uuid.h in its own header, so the propagated build input should be there. I opened #10549 for this, maybe you can take a look?
