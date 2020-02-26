From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.msgpack: 0.6.2 -> 1.0.0
Date: Wed, 26 Feb 2020 20:07:00 +0000
Message-ID: <80934.c591618089@nixpkgs.nixlore.dev>
In-Reply-To: <80934@nixpkgs.nixlore.dev>
References: <80934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80934#issuecomment-591618089
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is literally the problem Nix is supposed to fix

@NilsIrl this is more or less specific to python, where there's not many good abstractions for introducing/removing visible packages to the python interpreter.

In other words, python doesn't have a `patchelf` which is able to make executables refer to their exact dependencies.
