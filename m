From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdnsd service: init
Date: Fri, 12 Feb 2016 11:41:37 +0000
Message-ID: <12932.c183290197@nixpkgs.nixlore.dev>
In-Reply-To: <12932@nixpkgs.nixlore.dev>
References: <12932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12932#issuecomment-183290197
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, though I haven't tested this by myself. Thanks! One minor issue left is that cache directory with spaces in it would break because of no quoting in `preStart` script. I'll merge this in a few days (to leave a window for others to comment) -- if noone beats me to it before.
