From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sat, 07 Mar 2015 15:19:47 +0000
Message-ID: <4678.c77693444@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-77693444
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chisheel @vcunat Thanks for testing. Yes, I think all problematic cases have been covered now with the latest ISO.

I'm all for getting this merged well before the next milestone is released (15.05). That way there is a bigger chance people come across potential problems. If there are problems I'm guessing it is in incompatiblities in options. I think those are covered, but it's hard to be sure without people trying it with their own configurations. So, yes, merging would be a good option at this time I think.
