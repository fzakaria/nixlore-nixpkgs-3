From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Mon, 17 Aug 2015 11:24:15 +0000
Message-ID: <8519.c131785551@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-131785551
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your patch is structurally broken because it solves a problem that exists for many programs in a way that doesn't work for any of them except Emacs. I think it's fine to live with that kind of hack if a superior solution is very hard to implement or doesn't even exist. In this particular case, however, a proper solution is both simple and readily available, so I see no reason to accept a patch that won't work except for some fraction of the user base, i.e. Emacs users.
