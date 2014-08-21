From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CD-Image size
Date: Thu, 21 Aug 2014 16:36:09 +0000
Message-ID: <3714.c52946387@nixpkgs.nixlore.dev>
In-Reply-To: <3714@nixpkgs.nixlore.dev>
References: <3714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3714#issuecomment-52946387
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm among those interested in runtime size reduction for the upcoming Sprint, so it's possible we'll be much further in this in around a week. (without changing the package set, just pruning the dev stuff)

Independently, I don't much see point in actually reducing the image size itself, except to reduce the download time (which _could_ be nontrivial for some people). Where I live the price difference between CD-R and DVD+R is negligible, moreover drives without DVD support are actually hard to get, and USB drives are even more portable and cheaper option (due to reusability).
