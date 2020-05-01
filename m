From: "firmero" <firmero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: refactor pnames and derivations headers
Date: Fri, 01 May 2020 15:31:16 +0000
Message-ID: <86430.c622435222@nixpkgs.nixlore.dev>
In-Reply-To: <86430@nixpkgs.nixlore.dev>
References: <86430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86430#issuecomment-622435222
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds reasonable, though can't quite remember what's the convention with the unstable bit (ie. should it be part of the name or version).

Grepping on repo:

`grep -rw "unstable"  | grep "pname =" | wc -l`
gives me 108

`grep -rw "unstable"  | grep "version =" | wc -l`
gives me 266
