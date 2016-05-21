From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 2.2.0 -> 2.3.0
Date: Sat, 21 May 2016 21:15:08 +0000
Message-ID: <15596.c220800674@nixpkgs.nixlore.dev>
In-Reply-To: <15596@nixpkgs.nixlore.dev>
References: <15596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15596#issuecomment-220800674
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on splitting out the alias changes — while I'd like them to go too, they don't belong here in a package update PR, and belong in the wider discussion of #15598.
As a more package update relevant concern, but not a very immediate one, we might want to check on hidden deps like the `| tr` and such I patched up recently, especially when we upgrade to newer versions of fish.
