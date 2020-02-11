From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: ship static library, too
Date: Tue, 11 Feb 2020 09:11:20 +0000
Message-ID: <52122.c584537451@nixpkgs.nixlore.dev>
In-Reply-To: <52122@nixpkgs.nixlore.dev>
References: <52122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52122#issuecomment-584537451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice: will this one work for your use case(s) instead?  #79810

I did test `pkgsStatic.lmdb` looks good.  (That has the advantage of being set up as fully static with musl.)
