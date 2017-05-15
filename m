From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch: 1.9.0 -> 2.4.1
Date: Mon, 15 May 2017 06:24:44 +0000
Message-ID: <25786.c301386718@nixpkgs.nixlore.dev>
In-Reply-To: <25786@nixpkgs.nixlore.dev>
References: <25786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25786#issuecomment-301386718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the latest version of pythonPackages.pyelasticsearch requires
pythonPackages.elasticsearch < 2, we preserve the old version.

The last pyelasticsearch update we got is one and a half year ago and the package is hardly seeing any maintenance, so I think its better to just remove the expression.

@dtulig , you originally added the expression.
