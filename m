From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchpatch: quote excludes
Date: Sun, 15 Jul 2018 08:12:05 +0000
Message-ID: <43538.c405075059@nixpkgs.nixlore.dev>
In-Reply-To: <43538@nixpkgs.nixlore.dev>
References: <43538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43538#issuecomment-405075059
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Oh I only grepped through master. But the patch fetched in that commit actually ends up to be empty. That has happened to me more often than I'd like and I recognize the hash by now :grin: 

So that shows that we should probably apply this to 18.03 too.

@volth Good point. Changed.

@Ericson2314 I think it makes sense to offer both, so I included that.
