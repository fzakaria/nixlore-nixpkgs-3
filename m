From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impurity in haskell builds
Date: Wed, 03 May 2017 11:10:01 +0000
Message-ID: <25447.c298882384@nixpkgs.nixlore.dev>
In-Reply-To: <25447@nixpkgs.nixlore.dev>
References: <25447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25447#issuecomment-298882384
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a huge amount, but it's more likely as a source of non-determinism than other things. I'm not suggesting we turn this off just based on this one report, but if we get more of these then I think we should consider it.
