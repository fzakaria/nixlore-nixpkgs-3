From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Thu, 25 Jan 2018 11:33:35 +0000
Message-ID: <34065.c360441210@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#issuecomment-360441210
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the PR.

I think you could squash some commits (at least c884297 and 7764e2d).

e76684e should probably be renamed `openmpi: add markuskowa as maintainer`,

And finally, 8d6b322 should be renamed `openmpi: add zlib support`
