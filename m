From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: 3.6 -> 3.7
Date: Sat, 07 Jul 2018 13:45:58 +0000
Message-ID: <42777.c403216872@nixpkgs.nixlore.dev>
In-Reply-To: <42777@nixpkgs.nixlore.dev>
References: <42777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42777#issuecomment-403216872
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don'y have any numbers, but I tried compiling some stuff once and e.g. found an incompatibility in SQLAlchemy, whis is one of the bigger players: https://bitbucket.org/zzzeek/sqlalchemy/issues/4291/test-failures-with-python-37
PyYAML also comes to mind: https://github.com/yaml/pyyaml/issues/193.
I think there are many more examples, these are just two major ones I came across when testing packages I frequently use.
