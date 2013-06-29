From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set default kernel to 3.8
Date: Sat, 29 Jun 2013 10:35:21 +0000
Message-ID: <501.c20227788@nixpkgs.nixlore.dev>
In-Reply-To: <501@nixpkgs.nixlore.dev>
References: <501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501#issuecomment-20227788
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we have to take two steps:
- Upgrade now to 3.4 (in stdenv-updates branch), since the consensus seems to be "use long-term kernel"
- Discuss how/when to handle long-term kernel ugrades
