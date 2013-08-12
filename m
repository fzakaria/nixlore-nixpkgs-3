From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Mon, 12 Aug 2013 23:30:35 +0000
Message-ID: <815.c22533631@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22533631
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor tnx for feedback
- i've removed my custom stuff and point to default buildout eggs cache directory (will be created if it doesnt exist). note that if you are running pypi2nix for the first time it will take quite some time since it has to pull down all the dependencies from pyramid and plone (around 300). this will be only needed once.
- add nicer error when you forget to provide json file ("Usage:...")
