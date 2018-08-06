From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: symlink propagated docs
Date: Mon, 06 Aug 2018 20:54:35 +0000
Message-ID: <44558.c410849823@nixpkgs.nixlore.dev>
In-Reply-To: <44558@nixpkgs.nixlore.dev>
References: <44558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44558#issuecomment-410849823
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just struck me that this can be simplified even more with the changes I already made here. Dropped all explicit `propagateDoc` uses from everywhere, it works out automagically anyway.
