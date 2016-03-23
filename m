From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens-4.12.3 broken using ghc-7.10.3
Date: Wed, 23 Mar 2016 17:39:11 +0000
Message-ID: <14162.c200459664@nixpkgs.nixlore.dev>
In-Reply-To: <14162@nixpkgs.nixlore.dev>
References: <14162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14162#issuecomment-200459664
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I might not be familiar enough with package structure of haskell packages. This means, there is no continuous integration for the different package sets? I recognized that this specific lens version is exempt from hydra builds. Does this mean, that incompatibilities with specific package sets are not to be addressed when discovered? Anyway, I think it's safe to close this issue, then.
