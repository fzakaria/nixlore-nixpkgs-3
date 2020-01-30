From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.8.0 -> 0.9.0
Date: Thu, 30 Jan 2020 11:17:17 +0000
Message-ID: <78782.c580206594@nixpkgs.nixlore.dev>
In-Reply-To: <78782@nixpkgs.nixlore.dev>
References: <78782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78782#issuecomment-580206594
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@filalex77 sorry to re-request your review: like @evanjs mentions above, just bumping version broke the tests since [test binaries where moved to a separate cargo feature](https://github.com/nushell/nushell/commit/3c01526869ab5811fef2ff2180da30cd2c6dc3eb) and I didn't notice it straight away.

Could you, please, ask OfBorg for a build so a Darwin builder builds it too? It built without issues on my OSX machine but double-checking would be nice.
