From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Z3 Python bindings should have a Python 3 variant
Date: Fri, 29 Jun 2018 23:18:22 +0000
Message-ID: <42603.c401496613@nixpkgs.nixlore.dev>
In-Reply-To: <42603@nixpkgs.nixlore.dev>
References: <42603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42603#issuecomment-401496613
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried and failed:

    z3-solver = callPackage ../applications/science/logic/z3 { };

It would appear that I need to find a way to incant `buildPythonPackage` on the Z3 tree in some way.
