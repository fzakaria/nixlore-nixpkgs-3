From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 03:29:07 +0000
Message-ID: <26805.c354583048@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-354583048
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari Thanks for your very thoughtful and thorough review!

I fixed everything I could (including start cookbook with your examples) that wouldn't cause a mass rebuild (e.g. more comments in `pkgs/generic/setup.sh`). Those I'll make after and merge as we work through https://github.com/NixOS/nixpkgs/pull/30882. That way the last few stalled-looking jobs finish OK (We can already see how they turned out before, but just to double check.)

I'll be around a lil bit tomorrow to help put out any fires (e.g. some rustc on Darwin) that may arise.

Code-churn wise, this cross saga is all downhill from hill. :)
