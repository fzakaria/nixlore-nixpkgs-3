From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix build on x86_64-darwin
Date: Thu, 20 Dec 2018 17:44:39 +0000
Message-ID: <52566.c449079754@nixpkgs.nixlore.dev>
In-Reply-To: <52566@nixpkgs.nixlore.dev>
References: <52566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52566#issuecomment-449079754
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the rebuild count if we make the patch darwin only? Given that this only rebuilds existing failures and the hydra queue is relatively small at the moment I'd prefer to put this in master to fix the regressions.
