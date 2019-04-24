From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages: fix missing PyPI references
Date: Wed, 24 Apr 2019 08:40:16 +0000
Message-ID: <60147.r229971150@nixpkgs.nixlore.dev>
In-Reply-To: <60147@nixpkgs.nixlore.dev>
References: <60147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60147#pullrequestreview-229971150
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`pname`s should adhere to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names), e.g. `tl-eggdeps` instead of `tl.eggdeps`. If necessary, the PyPI `pname` can be specified inside `fetchPypi`.
