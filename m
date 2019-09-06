From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jailbreak-cabal: updated package needs updated Cabal library
Date: Fri, 06 Sep 2019 04:27:09 +0000
Message-ID: <68157.c528702788@nixpkgs.nixlore.dev>
In-Reply-To: <68157@nixpkgs.nixlore.dev>
References: <68157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68157#issuecomment-528702788
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split it out, and it seemed appropriate (when possible) to just drop the override next to `cabal-install`, since they would almost certainly have to be updated simultaneously.
