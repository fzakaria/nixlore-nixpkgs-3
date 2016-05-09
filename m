From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mitmproxy is broken, likely everywhere, due to releases moving
Date: Mon, 09 May 2016 16:49:52 +0000
Message-ID: <15041.c217921098@nixpkgs.nixlore.dev>
In-Reply-To: <15041@nixpkgs.nixlore.dev>
References: <15041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15041#issuecomment-217921098
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I'll send two commits then. One that fixes this without taking a dependency on the new wheel support (so that this can be back ported to stable releases) and then a new one changing to wheel?

Or is the second one unnecessary?
