From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Wed, 08 May 2013 22:59:12 +0000
Message-ID: <490.c17639376@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-17639376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that I setup the mesa driver search path to `/run/current-system/sw/lib/dri/` so I hope it should be enough to add `mesa_drivers` to the system packages and they should be found.
