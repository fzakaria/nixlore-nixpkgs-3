From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add makeWrapperArgs argument to buildPythonPackage
Date: Sun, 24 May 2015 11:21:45 +0000
Message-ID: <7936.c105003162@nixpkgs.nixlore.dev>
In-Reply-To: <7936@nixpkgs.nixlore.dev>
References: <7936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7936#issuecomment-105003162
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, May 24 2015, Allen Nelson wrote:

> @domenkozar that's true, but the idea is that passing literal arguments to `makeWrapper` means that (a) developers have to go look at how `makeWrapper` works to see how to supply arguments, and (b) if the functionality of `makeWrapper` were to change at some point in the future, it would break python derivations. I'm not completely set, and I think it doesn't make a huge difference either way, but I prefer the higher level approach which doesn't have these issues.

makeWrapper is the standard way of making wrappers. If that were to
change, a lot in nixpkgs would need to be changed.

## 

Florian Friesdorf flo@chaoflow.net
GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
