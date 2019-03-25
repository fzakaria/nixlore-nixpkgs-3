From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root5: fix build
Date: Mon, 25 Mar 2019 03:39:52 +0000
Message-ID: <58108.c476044411@nixpkgs.nixlore.dev>
In-Reply-To: <58108@nixpkgs.nixlore.dev>
References: <58108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58108#issuecomment-476044411
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW would it make sense to bump this to latest 5.x while visiting it?
78c6129160560307216b3b308d965b4834b67634 is what I mean.

(I imagine moving to the 6 series is a bigger deal--from packaging or usage perspectives?)

EDIT: nevermind the 5.x update, the patches will require some work so probably best to handle separately, waiting for a sufficiently motivated person :).  No reason to make this block on tackling that, un-breaking :+1:!

Since builders time out I'll at least confirm it builds on environments available to me...
