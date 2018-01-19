From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: fix patch hash
Date: Fri, 19 Jan 2018 15:21:54 +0000
Message-ID: <30992.c358995863@nixpkgs.nixlore.dev>
In-Reply-To: <30992@nixpkgs.nixlore.dev>
References: <30992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30992#issuecomment-358995863
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be healthy in master again (maybe due to @Ericson2314's recent change to `fetchpatch`?), but is still broken in 17.09. I'm confused.

Edit: not that either. No idea what's wrong, but I'm going to fix the hash in 17.09 and move on.
