From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Thu, 08 Nov 2018 07:44:59 +0000
Message-ID: <47059.c436902172@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-436902172
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I've rebased on master again and squashed together things. I've also added nautilus-python as a dep to gsconnect.

I also looked into upgrading gsconnect and 14 worked fine. But 15 crashed on startup (not build) because it needed some schemas for mutter or something.

I'd say that it mostly "works" as it is right now. I've been using it as a daily driver for quite a while. But the expression is probably very bloated...

I'm not sure how the nautilus-integration should look because I didn't notice any difference in nautilus after adding that dep.
