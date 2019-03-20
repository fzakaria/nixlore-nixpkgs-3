From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] purescript: fix purescript derivation using easy-purescript-nix
Date: Wed, 20 Mar 2019 13:44:42 +0000
Message-ID: <57927.r216718881@nixpkgs.nixlore.dev>
In-Reply-To: <57927@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927#pullrequestreview-216718881
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much! I left quite a bit of `suggested changes`, but really they were almost entirely dropping `pkgs.` off dependencies.

The code looks good. The formatting is not quite consistent with the rest of nixpkgs, but it isn't a very long package and the formatting isn't bad. 

Thank you for the second commit you already made -- inlining the expression, that definitely is important for inclusion as we don't support importing code which we fetched.
