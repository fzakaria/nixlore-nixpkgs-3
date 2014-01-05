From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: switch to wheel format
Date: Sun, 05 Jan 2014 13:46:41 +0000
Message-ID: <329.c31604492@nixpkgs.nixlore.dev>
In-Reply-To: <329@nixpkgs.nixlore.dev>
References: <329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329#issuecomment-31604492
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have researched if we win anything by using wheels, not really.

We essentially do:

`python setup.py build && python setup.py install` and replacing that with wheels just a different process for the same benefit.
