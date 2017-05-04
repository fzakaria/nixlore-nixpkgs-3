From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Thu, 04 May 2017 19:32:22 +0000
Message-ID: <25414.c299286248@nixpkgs.nixlore.dev>
In-Reply-To: <25414@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#issuecomment-299286248
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus Yeah I didn't think about that case, that's one of the reasons why propagated inputs are generally discouraged. As for customising a package I think that should be done in the pythonPackages fixpoint, that way all the packages you use will get a consistent view.
