From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-usbtmc: rename from 'usbtmc' to fix build
Date: Sun, 27 Dec 2026 13:37:56 +0000
Message-ID: <608046.c8121626798@nixpkgs.nixlore.dev>
In-Reply-To: <608046@nixpkgs.nixlore.dev>
References: <608046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608046#issuecomment-8121626798
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227133756.0WF-5PqOVwMM7NOlHifwjVol4JnMzzBU3MDvplBIpkA@z>

Hmm, it seems this package does not match the [name on pypi](https://pypi.org/project/python-usbtmc/), as required by the [guidelines](https://github.com/NixOS/nixpkgs/blob/08ac72cbed1a9c80793a85c0cc28c4596ef1896a/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines). Please also rename the package to `python-usbtmc` and leave an alias at `usbtmc`.
