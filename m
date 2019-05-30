From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading the latest bootable Azure image to stable requires stepping, results in broken image
Date: Thu, 30 May 2019 00:49:02 +0000
Message-ID: <62228.c497159505@nixpkgs.nixlore.dev>
In-Reply-To: <62228@nixpkgs.nixlore.dev>
References: <62228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62228#issuecomment-497159505
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought you could go from 17.09 -> 19.03 without any issue, but I think I only tried it once. Going forward, I'd like to keep it so you can go from 17.09 to any future version. But it's pretty difficult to backport those things pre-17.09. Maybe we can make some tests to verify this works?

Anyway, could we just upload a newer azure image to fix this? I'm not sure who has permissions to do that ? Someone must still have it... /cc @rbvermaa @edolstra @vcunat @Phreedom 

related to #3986 and #36262
