From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: init at 1.0.8
Date: Mon, 23 Sep 2019 23:10:53 +0000
Message-ID: <64276.c534319916@nixpkgs.nixlore.dev>
In-Reply-To: <64276@nixpkgs.nixlore.dev>
References: <64276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64276#issuecomment-534319916
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I unfortunately couldn't get the `.cmake` files to properly install right, so I think that we'll probably need some patches upstream. In the mean time, this version does expose the headers and libraries in the usual way, and also enables the secure memory allocator by default (at a marginal slowdown, which can optionally be turned off)
