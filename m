From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: change fetchCargoTarball default to opt-out
Date: Thu, 13 Feb 2020 17:18:02 +0000
Message-ID: <79978.c585870115@nixpkgs.nixlore.dev>
In-Reply-To: <79978@nixpkgs.nixlore.dev>
References: <79978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79978#issuecomment-585870115
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice to see ofborg agrees this causes 0 rebuilds :)
> 
> CC @worldofpeace @disassembler once merged I'll backport this to 20.03, but doing so requires #79981 first (which has the implementation, defaulted to false, and the removeAttrs fixes to allow this PR to be a clean no-rebuild change).

I approved it, but I will defer integration to those who are informed.
