From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: determinism of the interpreters and bytecode (pyc) files
Date: Wed, 08 Feb 2017 22:01:35 +0000
Message-ID: <22570.c278475950@nixpkgs.nixlore.dev>
In-Reply-To: <22570@nixpkgs.nixlore.dev>
References: <22570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22570#issuecomment-278475950
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edanaher you couldn't tell any difference with Python 2?

On Python 2 we use [this patch](https://github.com/NixOS/nixpkgs/blob/1da6775/pkgs/development/interpreters/python/cpython/2.7/deterministic-build.patch) and we need to port this to Python 3. Unfortunately, the touched files are quite different in 3.
