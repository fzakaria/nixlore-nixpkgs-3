From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add a few python packages
Date: Wed, 25 Sep 2013 17:41:18 +0000
Message-ID: <994.c25108505@nixpkgs.nixlore.dev>
In-Reply-To: <994@nixpkgs.nixlore.dev>
References: <994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/994#issuecomment-25108505
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker 

i've been experimenting with overriding on the plane and i think i found the solution where you only define overrides once. so in case packaging of Sentry and Celery you are only going to provide overrides for Django once.

about those those failing tests i would really like to use your piece of code to calculate dependencies and fetched metadata. can you point me again to that code. i'll see if i have time to incorporate it into pypi2nix.

is there anything else that worries you? i would be glad to fix it (if its possible to fix it).

as a result i would like to package all python packages on pypi.python.org (or at least most of them) but that would be done outside hydra.nixos.org ofcourse.
