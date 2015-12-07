From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Mon, 07 Dec 2015 11:45:05 +0000
Message-ID: <10450.c162498956@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-162498956
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idris-lang/Idris-dev#2739 fixed finding gmp at _Idris_ compile time. As a temporary workaround `NIX_LDFLAGS` pointing to your lib dir might work.
