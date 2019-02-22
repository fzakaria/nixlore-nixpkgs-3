From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 239.20190219 -> 241.20190221
Date: Fri, 22 Feb 2019 10:03:31 +0000
Message-ID: <56184.c466343417@nixpkgs.nixlore.dev>
In-Reply-To: <56184@nixpkgs.nixlore.dev>
References: <56184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56184#issuecomment-466343417
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few months ago I attempted to rebase our v239 onto the stable branch. It turned out to be very intrusive. Back then I wrote two additional changes for our systemd for:

https://github.com/andir/systemd/commit/300073d3810c79c6beb3ac2854638b7a095b8e90
https://github.com/andir/systemd/commit/f0afc7c37a04e895df2ae3eeeddb4e53de659701

Specifially the generator change was required to fix some of the expected behaviour on NixOS.

I have not checked if those are still required or should still be applied thought.
