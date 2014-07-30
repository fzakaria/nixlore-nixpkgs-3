From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.license and meta.licenses standardisation
Date: Wed, 30 Jul 2014 18:40:21 +0000
Message-ID: <739.c50660560@nixpkgs.nixlore.dev>
In-Reply-To: <739@nixpkgs.nixlore.dev>
References: <739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/739#issuecomment-50660560
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First bullet is addressed in #3408. For more complicated cases when it's not all one single license, I don't know how deep should we go. Choice from multiple licenses is probably the most common and using nix lists for that is suggestive, but it occasionally happens that multiple licenses need to be complied to _at once_ (different files/parts under different licenses) or even more complex combinations. I don't see any possibility of "smooth extension" in such directions.
