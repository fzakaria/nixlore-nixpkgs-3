From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages: update setuptools, many updates and fixes
Date: Fri, 22 Jan 2016 21:19:57 +0000
Message-ID: <12552.c174052193@nixpkgs.nixlore.dev>
In-Reply-To: <12552@nixpkgs.nixlore.dev>
References: <12552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12552#issuecomment-174052193
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some pypy packages build but cannot install the wheel:
- urwid: https://headcounter.org/hydra/build/869239/nixlog/1/raw
- PyStemmer: https://headcounter.org/hydra/build/871408/nixlog/1/raw
- ldap: https://headcounter.org/hydra/build/874586/nixlog/1/raw
- lxml: https://headcounter.org/hydra/build/869337/nixlog/1/raw

Related issue: https://github.com/gevent/gevent/issues/722
And at Pip: https://github.com/pypa/pip/issues/3414

They all seem to be having extension types but supposedly are supported on pypy.
Any ideas @domenkozar ?
