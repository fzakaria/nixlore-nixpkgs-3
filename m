From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: temp fix for font size on Retina displays
Date: Thu, 31 Aug 2017 11:14:10 +0000
Message-ID: <27392.c326264998@nixpkgs.nixlore.dev>
In-Reply-To: <27392@nixpkgs.nixlore.dev>
References: <27392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27392#issuecomment-326264998
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream has applied the patch. Would you please use fetchpatch instead of adding the patch to the repo?

Sorry I did not get around to this.  It might be better just to upgrade pango to 1.40.11 now.  I have tried that out here and it seems to work.
