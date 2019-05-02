From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: cargo-vendor upgrade broke cargoSha256 hashes
Date: Thu, 02 May 2019 08:13:54 +0000
Message-ID: <60668.c488586604@nixpkgs.nixlore.dev>
In-Reply-To: <60668@nixpkgs.nixlore.dev>
References: <60668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60668#issuecomment-488586604
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made a diff of `rainicorn.cargoDeps`:
https://s.h4ck.space/523cccf073d06304e2936e58f95fa8d887293942-rainicorn-vendor-diff.html

The left side is aarch64, the right side is x86_64. Both are done on the same git revision (523cccf073d06304e2936e58f95fa8d887293942).
