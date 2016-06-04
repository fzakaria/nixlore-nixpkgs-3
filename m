From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install virtualenvwrapper for Python 3.5
Date: Sat, 04 Jun 2016 17:27:03 +0000
Message-ID: <15973.c223767718@nixpkgs.nixlore.dev>
In-Reply-To: <15973@nixpkgs.nixlore.dev>
References: <15973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15973#issuecomment-223767718
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Pypi](https://pypi.python.org/pypi/virtualenvwrapper/) suggests virtualenvwrapper itself is not tested on python 3.5.
Maybe you can use `pythonPackages34.virtualenvwrapper`?
