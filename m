From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.can: 3.1.0 -> 3.3.1
Date: Sat, 07 Sep 2019 12:53:38 +0000
Message-ID: <68259.c529105715@nixpkgs.nixlore.dev>
In-Reply-To: <68259@nixpkgs.nixlore.dev>
References: <68259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68259#issuecomment-529105715
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I needed to upgrade `hypothesis` package to make Python 2 work. Another Python package `XlsxWriter` also required this updated version of `hypothesis` in order for its update to work, so I just added all these three updates to this same PR. I'm now running nox review..
