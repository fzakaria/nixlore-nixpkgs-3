From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Sat, 08 Jul 2017 00:12:39 +0000
Message-ID: <27093.c313820091@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313820091
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would not help you since it contains 600 unrelated routes I import from BGP routing protocol, while the actual interesting routes are in a different routing table and get accessed via source routing rules. But believe me, it is not your routing table. Your one is pretty standard.
