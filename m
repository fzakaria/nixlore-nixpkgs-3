From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.10.1 -> 2.10.2
Date: Wed, 16 Nov 2016 17:13:07 +0000
Message-ID: <20451.c261008508@nixpkgs.nixlore.dev>
In-Reply-To: <20451@nixpkgs.nixlore.dev>
References: <20451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20451#issuecomment-261008508
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this actually mass rebuild? All the fetchgits are fixed output. I can put it in my rollup branch, but only want to do that if it is being backported, too. It doesn't seem to have changes demanding backporting.

How about when I merge my rollup, I merge this one?
