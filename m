From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pip 19.1.1 -> 19.2.3
Date: Fri, 30 Aug 2019 16:20:01 +0000
Message-ID: <67734.c526662484@nixpkgs.nixlore.dev>
In-Reply-To: <67734@nixpkgs.nixlore.dev>
References: <67734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67734#issuecomment-526662484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the reply, this seems to rebuild quite a lot of packages and if there are already updates by the maintainer I'm closing this.

pip gets used in the default `buildPythonPackage`, so updating pip will likely rebuild most python packages.
