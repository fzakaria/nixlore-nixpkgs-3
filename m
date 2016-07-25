From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Apache configuration improvements
Date: Mon, 25 Jul 2016 20:03:49 +0000
Message-ID: <9435.c235067571@nixpkgs.nixlore.dev>
In-Reply-To: <9435@nixpkgs.nixlore.dev>
References: <9435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9435#issuecomment-235067571
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm totally forgot about this one. IIRC the problem was that when testing the configuration it needed to access the network for verifying SSL certificates. I suppose that could be fixed by stripping them out before testing, or at least filter out errors due to SSL certificates.

Problem is that I'm not using Apache at the moment. Anybody up for completing this?
