From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: python2 -> python3
Date: Thu, 19 Dec 2019 02:28:17 +0000
Message-ID: <75916.c567302591@nixpkgs.nixlore.dev>
In-Reply-To: <75916@nixpkgs.nixlore.dev>
References: <75916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75916#issuecomment-567302591
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, python2 added a `__future__` module to bridge thegap to py3, and it continues to work in py3: https://docs.python.org/3.8/library/__future__.html https://docs.python.org/2/library/__future__.html Seeing an `import __future__` statement means the author is intentionally supporting 2 and 3.

Oh, `future` != `__future__` :smile: But this should still be a `buildInputs`?
