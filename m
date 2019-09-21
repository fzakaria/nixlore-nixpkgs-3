From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Sat, 21 Sep 2019 08:27:24 +0000
Message-ID: <45299.c533779530@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-533779530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Possible deadlock detected; I'm sorry, I was confused apparently._

It's interesting that in current nixpkgs the error doesn't happen for me anymore, even though gf2x wasn't touched (gcc upgrade or something?).  Still on that previous nixpkgs commit I do get that error, and when I use gf2x master (b7a5f021) there, that error goes away.  I didn't try to understand the whys.
