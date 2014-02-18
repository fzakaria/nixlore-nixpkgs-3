From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: define defaut state dir (/var...) prefix
Date: Tue, 18 Feb 2014 16:21:18 +0000
Message-ID: <1773.c35401388@nixpkgs.nixlore.dev>
In-Reply-To: <1773@nixpkgs.nixlore.dev>
References: <1773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1773#issuecomment-35401388
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: many packages need to know the state dir at configure-time (so rebuild is typically needed).
