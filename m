From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pytest: 5.2.4 -> 5.3.1
Date: Wed, 04 Dec 2019 07:35:52 +0000
Message-ID: <74917.c561516089@nixpkgs.nixlore.dev>
In-Reply-To: <74917@nixpkgs.nixlore.dev>
References: <74917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74917#issuecomment-561516089
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests itself are one thing. The hard part is decision making based on the results of the tests; it never happens that everything passes so how do you choose whether to go ahead or not. See e.g. how we use channels in Nixpkgs.
