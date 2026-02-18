From: "aurelivia" <aurelivia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Wed, 18 Feb 2026 20:34:39 +0000
Message-ID: <475318.c3923079235@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-3923079235
X-GitHub-Login: aurelivia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260218203439.5qhfPpBJHWromZ2oNl3NX0y6-HIJ-4H2bRiGng6l1Js@z>

Hey @Hythera, as we are using the same build script for Waterfox at the moment, I'm curious: Is WebGPU is working for you? I have two machines, one Nvidia and one AMD, and on both of them, I get the following error with Waterfox:
```
[GFX1-]: glxtest: libpci missing
[GFX1-]: glxtest: libEGL missing
[GFX1-]: glxtest: EGL test failed
[GFX1-]: No GPUs detected via PCI
```
whereas I have tried my same set of preferences/env/etc. on both firefox unwrapped, firefox bin, and librewolf, and none of them experience this. I also don't see anything of the sort reported as an issue at Waterfox, so I'm wondering if this might be a build issue of some sort, or whether I should maybe open something upstream.
