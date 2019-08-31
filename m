From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Sat, 31 Aug 2019 00:18:56 +0000
Message-ID: <67667.c526783268@nixpkgs.nixlore.dev>
In-Reply-To: <67667@nixpkgs.nixlore.dev>
References: <67667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667#issuecomment-526783268
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So downloading the latest unstable minimal image 
* https://hydra.nixos.org/build/99547000/download/1/nixos-minimal-19.09pre191189.52be1a3de07-x86_64-linux.iso

Firefox said 536 MB.

I built the image on this branch and used `du`
```
du --human-readable nixos-minimal-19.09pre130979.gfedcba-x86_64-linux.iso 
537M	nixos-minimal-19.09pre130979.gfedcba-x86_64-linux.iso
```

Seems fine, think that's the correct check to be doing.
