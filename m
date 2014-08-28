From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override core packages in ghc
Date: Thu, 28 Aug 2014 08:41:06 +0000
Message-ID: <3822.c53688441@nixpkgs.nixlore.dev>
In-Reply-To: <3822@nixpkgs.nixlore.dev>
References: <3822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3822#issuecomment-53688441
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no provider of the `ghc` package other than ghc, you cannot build that library from Hackage. So `ghc` and all its dependencies must be shipped with the compiler, right?
