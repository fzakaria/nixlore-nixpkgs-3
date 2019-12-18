From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Wed, 18 Dec 2019 22:14:11 +0000
Message-ID: <74619.c567236456@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-567236456
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, i have little empathy for projects that still rely on python2. In 2011, they made it official that there will not be a python2.8 with [PEP 404](https://www.python.org/dev/peps/pep-0404/). This means that there was ~4 years given to respond, then it was extended on a 5 year LTS loan.

Not vectoring a project to do the eventual switch seems like a grave oversight.
