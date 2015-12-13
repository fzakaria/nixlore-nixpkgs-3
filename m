From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a python package without adding it to PYTHONPATH
Date: Sun, 13 Dec 2015 19:02:09 +0000
Message-ID: <11423.c164288000@nixpkgs.nixlore.dev>
In-Reply-To: <11423@nixpkgs.nixlore.dev>
References: <11423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11423#issuecomment-164288000
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that makes sense. An example is when you want to use the [Nuitka](http://nuitka.net/) Python compiler. Nuitka can compile both Python 2 and 3 code. However, Nuitka [requires](http://nuitka.net/doc/user-manual.html#requirements) the [Scons](http://scons.org/) tool, which is Python 2 based.
