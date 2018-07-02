From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel graphics performance degraded after upgrade to kernel 4.14
Date: Mon, 02 Jul 2018 22:20:25 +0000
Message-ID: <31999.c401955269@nixpkgs.nixlore.dev>
In-Reply-To: <31999@nixpkgs.nixlore.dev>
References: <31999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31999#issuecomment-401955269
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hint: you can just `perf` your `firefox` from both system generations (17.09 and master) and compare the reports to see what changed.

I would also `perf` under with an old kernel (like 4.9) on master and compare with the newer ones.
