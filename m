From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Thu, 07 Jun 2018 06:14:56 +0000
Message-ID: <41453.c395305266@nixpkgs.nixlore.dev>
In-Reply-To: <41453@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#issuecomment-395305266
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just confirmed that the current commit does build on my raspberry pi 3.

But this bit is a bit worrying to me, I will ask about it upstream as well.

```
----------------------------------------------------------------------
Ran 11199 tests in 52068.367s

OK
```

That it takes 14.5 hours to run the tests is a bit much maybe? Building the program takes about an hour.
