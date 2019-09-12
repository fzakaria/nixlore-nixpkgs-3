From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Thu, 12 Sep 2019 17:40:20 +0000
Message-ID: <68265.c530930021@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-530930021
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added an sd image builder, that builds a sensible-looking image, which is yet untested (I'll check later today). `nixos/release.nix` has serveral image builders as attributes. I'm not sure what purpose these have, as I can't see them being used in any instructions to actually create the images. Is this for hydra? I've added the rpi4 image there too, but I don't know if this is ideal.
