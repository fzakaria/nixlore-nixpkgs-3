From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bring Darwin frameworks and libs into scope in all packages by default
Date: Sun, 29 Oct 2017 23:09:11 +0000
Message-ID: <10653.c340310903@nixpkgs.nixlore.dev>
In-Reply-To: <10653@nixpkgs.nixlore.dev>
References: <10653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10653#issuecomment-340310903
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `darwin.callPackage` when doing some cleanup of the darwin expression, that could be used to enable this behaviour where desired.
