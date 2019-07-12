From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH
Date: Fri, 12 Jul 2019 11:09:01 +0000
Message-ID: <64634.c510847406@nixpkgs.nixlore.dev>
In-Reply-To: <64634@nixpkgs.nixlore.dev>
References: <64634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64634#issuecomment-510847406
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And if we move to using them both in `buildPythonPackage` we finally can get rid of [this abomination](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap-python.nix#L14)!. The world would definitely become a better place. So I'm all for going all in, again unless I miss anything.
