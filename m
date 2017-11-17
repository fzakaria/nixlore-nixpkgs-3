From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker & docker-machine-xhyve: enable darwin support
Date: Fri, 17 Nov 2017 21:44:56 +0000
Message-ID: <31737.c345373991@nixpkgs.nixlore.dev>
In-Reply-To: <31737@nixpkgs.nixlore.dev>
References: <31737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31737#issuecomment-345373991
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking through this a bit. I think yes, I'm a bit worried about sharing secrets about hosts but I think with our Hydra-like safeguards, we should be OK to share them.

_Actually_ doing so is another thing. Can you open an issue on grahamc/ofborg ?
