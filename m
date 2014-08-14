From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build some heavy packages with GHC 7.6.3 as well
Date: Thu, 14 Aug 2014 18:31:11 +0000
Message-ID: <3559.c52223074@nixpkgs.nixlore.dev>
In-Reply-To: <3559@nixpkgs.nixlore.dev>
References: <3559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3559#issuecomment-52223074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having those built by Hydra will also help to notice breakages.

Note: IMHO adding builds just for x86_64-linux may be enough, as it's more common.
