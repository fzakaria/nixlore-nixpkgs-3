From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: 3.2.4 -> 3.3.2 plus new dependencies
Date: Tue, 22 Jan 2019 14:45:16 +0000
Message-ID: <54466.c456424812@nixpkgs.nixlore.dev>
In-Reply-To: <54466@nixpkgs.nixlore.dev>
References: <54466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54466#issuecomment-456424812
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda I could also fetch the libraries from GitHub to get the tests

That's up to you. However, I suspect at least the aiohttp-socks tests to fail due to accessing the network.
