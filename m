From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tox clients and libraries updates
Date: Wed, 15 Feb 2017 11:26:52 +0000
Message-ID: <22775.c279986419@nixpkgs.nixlore.dev>
In-Reply-To: <22775@nixpkgs.nixlore.dev>
References: <22775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22775#issuecomment-279986419
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the naming of the libraries, the only user of "libtoxcore-dev" is "tox-prpl" which while not having any immediate plans to move to the proper libtoxcore, the main dev agrees that it is the way forward.

As a consequence, when that happens we will be left with "libtoxcore-old" and "libtoxcore" which seems reasonable.
