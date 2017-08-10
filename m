From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gnustep-make on osx 10.12
Date: Thu, 10 Aug 2017 18:05:54 +0000
Message-ID: <27946.c321629334@nixpkgs.nixlore.dev>
In-Reply-To: <27946@nixpkgs.nixlore.dev>
References: <27946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27946#issuecomment-321629334
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks similar, is the LC_LOAD_DYLINKER valid? That should be fixed in staging https://github.com/NixOS/nixpkgs/commit/bf8c1251708f013ecbcf3a1c6770a175e9161170.
