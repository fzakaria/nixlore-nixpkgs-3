From: "Alan01252" <Alan01252@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3: Fix python package not being pinned
Date: Fri, 17 Jan 2020 17:09:29 +0000
Message-ID: <77701.c575713859@nixpkgs.nixlore.dev>
In-Reply-To: <77701@nixpkgs.nixlore.dev>
References: <77701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77701#issuecomment-575713859
X-GitHub-Login: Alan01252
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using stable and just had this as an override which is why I had to pin aiohttp, and copy that config over from the latest unstable to get it to build on my machine.

Trying to upgrade just aiohttp package from unstable and get it working with this code warped my mind a little bit and I wasn't able to figure it out.
