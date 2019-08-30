From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Fri, 30 Aug 2019 16:11:50 +0000
Message-ID: <67768.c526659834@nixpkgs.nixlore.dev>
In-Reply-To: <67768@nixpkgs.nixlore.dev>
References: <67768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768#issuecomment-526659834
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Redis module should contain a note stating that this is a side-effect of enabling the module.

I extended the documentation of `redis.enable` accordingly.
