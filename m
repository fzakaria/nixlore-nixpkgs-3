From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.11] redis: 8.10.3 -> 8.10.5
Date: Mon, 21 Dec 2026 12:41:28 +0000
Message-ID: <600352.c7912314258@nixpkgs.nixlore.dev>
In-Reply-To: <600352@nixpkgs.nixlore.dev>
References: <600352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600352#issuecomment-7912314258
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how this affects NixOS, maybe redis updates should be evaluated carefully in the next days/weeks. What do you think?

Checking updates is always a good idea but this specific incident shouldn't affect us. Only credentials were leaked that have long been rotated now. In their [official statement](https://redis.io/blog/security-incident-redis-development-systems-122026/) they also claim to have checked almost all their repos and have found nothing suspicious.
