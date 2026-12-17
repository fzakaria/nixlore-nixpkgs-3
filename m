From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-check: disable test
Date: Thu, 17 Dec 2026 05:15:55 +0000
Message-ID: <603382.c7795979615@nixpkgs.nixlore.dev>
In-Reply-To: <603382@nixpkgs.nixlore.dev>
References: <603382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603382#issuecomment-7795979615
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217051555.KTMW3H8sOY6hAWPIZTBeQz9GszvjzYLYR5juhzvjOzA@z>

`python3.14-gcovr-8.9` fails on hydra, due to this package not building. Before that, version `python3.14-gcovr-8.4` worked. I guess an upgrade in `python3.14-gcovr-8.4` to `8.9` broke it and has nothing to do with `pytest-check`
https://hydra.nixos.org/build/357567326
`keeper` test fail due to local port 8080 being used on my system (no sandbox..)
