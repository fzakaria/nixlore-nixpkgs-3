From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-common: Add ZBUD
Date: Fri, 16 Sep 2016 13:16:24 +0000
Message-ID: <18661.c247597705@nixpkgs.nixlore.dev>
In-Reply-To: <18661@nixpkgs.nixlore.dev>
References: <18661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18661#issuecomment-247597705
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also make `ZSMALLOC m`? It appears that ZBUD was [made the default](https://lwn.net/Articles/549740/) back in 2013, so we can make ZSMALLOC a module to save space.
