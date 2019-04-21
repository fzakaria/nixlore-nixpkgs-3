From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardened: option to use hardened-malloc systemwide
Date: Sun, 21 Apr 2019 13:39:06 +0000
Message-ID: <59955.c485252524@nixpkgs.nixlore.dev>
In-Reply-To: <59955@nixpkgs.nixlore.dev>
References: <59955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59955#issuecomment-485252524
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My preference would be for the module to simply select "the best one", but then I don't know enough about the various hardened mallocs & their tradeoffs.

A general module could expose an option that lets you specify the path to the .so file or simply choose from one or more pre-defined alternatives ("graphene", "jemalloc", etc). Makes some sense to me, though there is decent potential for misconfiguration ...

I'll try to hack up something to better compare.
