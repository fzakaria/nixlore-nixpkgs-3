From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: konqueror could not use webkit engine
Date: Tue, 04 Feb 2014 10:54:59 +0000
Message-ID: <1670.c34048814@nixpkgs.nixlore.dev>
In-Reply-To: <1670@nixpkgs.nixlore.dev>
References: <1670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1670#issuecomment-34048814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that with nix(os) just installing two packages (even if into one env) doesn't mean they should "see" each other. _And that's quite good, since otherwise there are many problems when incompatible versions meet._

Such things are typically done by wrappers (a thin script that runs konqueror and passes paths to particular plugins).
