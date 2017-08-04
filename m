From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Fri, 04 Aug 2017 16:40:43 +0000
Message-ID: <27935.c320295989@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320295989
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd consider restoring the grsecurity kernel configuration instead of using the hardened config (I intended that one for vanilla only).  Then maybe integrate the kernel with the grsec nixos module (renaming it & updating the manual accordingly, esp. anything relevant to trademark issues).

I too would like free grsec to continue but I worry that this is selling something on the grsec legacy without really offering an equivalent product.
