From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Thu, 02 Aug 2018 22:56:24 +0000
Message-ID: <17494.c410093191@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-410093191
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopting into 18.09 not for definitive inclusion, but since it previously was part of release milestones.

* * *

I would like to know if the previous concerns are still relevant, and what work is being done to fix them, if any.

* * *

And while I was sending this, something related popped-up

>[18:54:47] &lt;symphorien> Nix is already ram hungry enough that I wouldn't like some ram to be used for /tmp  
> [18:55:46] &lt;infinisil> Good point heh 

 * https://logs.nix.samueldr.com/nixos/2018-08-02#1533250370-1533250311;

This may be a valid concern, with the previously shared concerns.
