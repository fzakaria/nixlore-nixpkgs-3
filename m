From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Retain updmap.cfg
Date: Wed, 24 Apr 2019 19:42:49 +0000
Message-ID: <58220.c486397420@nixpkgs.nixlore.dev>
In-Reply-To: <58220@nixpkgs.nixlore.dev>
References: <58220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58220#issuecomment-486397420
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for delay. I have some questions about effects of this change. I'm wondering if this updmap.cfg that comes with `texlive.pkgs.tetex` is consistent with the pre-generated maps that we ship. In the latest revision you enable map regeneration, I am wondering if this changes any maps or not.

My understanding is that regenerating maps doesn't really help anything you do. If we wanted to keep things simple, we would just drop that "updmap" call.
