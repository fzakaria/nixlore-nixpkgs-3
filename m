From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Sat, 30 Apr 2016 22:03:07 +0000
Message-ID: <15096.c215997975@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-215997975
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just picked a slightly different name to differentiate the option from the usual boolean `enable` but I am fine with any name.

> More importantly, I wonder whether itemizing the possibilities in the docstring is required, won't that duplicate information already present in the enum?

I agree, this is just noise and detailed information should be in `meta.doc`. I added a commit to fix that.
