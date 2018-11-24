From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 09:51:11 +0000
Message-ID: <50951.c441355957@nixpkgs.nixlore.dev>
In-Reply-To: <50951@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#issuecomment-441355957
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cartopy works only with Python 3.6. Not sure if that's a problem, or how to manage it

`buildPythonPackages` takes a parameter `disabled` when true, it won't build for that python interpreter version.

However from https://github.com/SciTools/cartopy/issues/1186 I can see that it does work for other interpreter versions, though they are looking to drop support for python2 very soon.

Shouldn't be a problem yet.
