From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] melonloader-installer: 4.4.0 -> 4.4.1, modernize, dotnet 9 -> 10
Date: Fri, 25 Dec 2026 20:33:52 +0000
Message-ID: <607034.r6510213240@nixpkgs.nixlore.dev>
In-Reply-To: <607034@nixpkgs.nixlore.dev>
References: <607034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607034#pullrequestreview-6510213240
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Goodness, thank you! Looks great. It happily built and ran on my machine, without needing to specify `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`. Much appreciated! 

Out of curiosity, is using `patches = [...]` falling out of favour?

Reviewed-by: WillemToorenburgh <WillemToorenburgh@users.noreply.github.com>
