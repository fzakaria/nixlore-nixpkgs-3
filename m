From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add dfhack
Date: Fri, 06 Nov 2015 01:21:34 +0000
Message-ID: <10800.c154255036@nixpkgs.nixlore.dev>
In-Reply-To: <10800@nixpkgs.nixlore.dev>
References: <10800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10800#issuecomment-154255036
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing that.

I'm aware that don't-copy-to-home isn't the target here, so that's perfectly fine.

As for #9972: Agreed. Manual steps are quite unfavorable. We just need to keep in mind to keep an upgrade path when we implement the don't-copy-to-home stuff. So don't worry about the separation of packages for now, we can split that later.
