From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullidentdmod: Init at 1.3
Date: Wed, 05 Sep 2018 09:08:00 +0000
Message-ID: <46040.c418656911@nixpkgs.nixlore.dev>
In-Reply-To: <46040@nixpkgs.nixlore.dev>
References: <46040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46040#issuecomment-418656911
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On most IRC networks, when the server fails to get an Ident response it falls back to the username given by client, but marks it as "not verified", usually by prefixing with a tilde; e.g. ~josh. Some IRC servers even go as far as blocking clients without an ident response,[2] the main reason being that it makes it much harder to connect via an "open proxy" or a system where you have compromised a single account of some form but do not have root (on Unix-like systems, only root can listen for network connections on ports below 1024). 
-- [Wikipedia](https://en.wikipedia.org/wiki/Ident_protocol#Uses)
