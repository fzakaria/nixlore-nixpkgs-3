From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Thu, 22 Mar 2018 15:03:59 +0000
Message-ID: <37462.c375338913@nixpkgs.nixlore.dev>
In-Reply-To: <37462@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#issuecomment-375338913
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it's a [known problem](https://github.com/niltonvolpato/python-progressbar/issues/28).  There's a fork with Python 3 support, but it doesn't seem to be on PyPI.  There's also `progressbar2`, which I think is the correct way forward, but it's not quite API-compatible and requires patches to the `bitmath` test suite.

I've just disabled `progressbar` for Python 3 for now.
