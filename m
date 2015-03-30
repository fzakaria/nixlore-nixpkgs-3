From: "kevinmarsh" <kevinmarsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update python package enum34 1.0 -> 1.0.4
Date: Mon, 30 Mar 2015 16:05:10 +0000
Message-ID: <7028.c87736365@nixpkgs.nixlore.dev>
In-Reply-To: <7028@nixpkgs.nixlore.dev>
References: <7028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7028#issuecomment-87736365
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it was added to the standard library in `3.4` ([docs](https://docs.python.org/3/library/enum.html), [pep-0435](https://www.python.org/dev/peps/pep-0435/)), so this package is just a backport of it to Python `2.4`-`3.3`. So really anyone using `3.4+` shouldn't be listing it as a dependency?
