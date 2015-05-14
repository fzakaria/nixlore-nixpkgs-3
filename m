From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: support large files,
Date: Thu, 14 May 2015 08:11:32 +0000
Message-ID: <6303.c101965423@nixpkgs.nixlore.dev>
In-Reply-To: <6303@nixpkgs.nixlore.dev>
References: <6303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6303#issuecomment-101965423
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But in `writeTextFile "${foo} ${bar} ${baz}"`, `foo`, `bar` and `baz` are all build dependencies, which I assume will be correct regardless of this change. Are they not available at runtime?

And BTW `passAsFile` is already in nixUnstable, so I was wrong and NixOS/nixpkgs#6411 should be usable actually.
