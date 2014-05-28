From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't rebuild with the manual: "The manual appears to depend on the location of Nixpkgs" ...
Date: Wed, 28 May 2014 18:30:04 +0000
Message-ID: <1898.c44446483@nixpkgs.nixlore.dev>
In-Reply-To: <1898@nixpkgs.nixlore.dev>
References: <1898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1898#issuecomment-44446483
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real solution is to generate a nixpkgs from what they're set to. The same thing happens when building a VM image and it would be great if the expressions you used are the ones the image gets. 

No idea how to express that though :frowning:.
