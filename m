From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LXC: make sure configure script does not guess
Date: Thu, 17 Dec 2015 10:09:31 +0000
Message-ID: <11773.c165406848@nixpkgs.nixlore.dev>
In-Reply-To: <11773@nixpkgs.nixlore.dev>
References: <11773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11773#issuecomment-165406848
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/11729.
We don't need its script anyway, do we?

On Debian it also call python's setup.py with Debian's extensions, while Python from Nix store is used.

In facts, I just made theses two options explicit. They were `none` and `unknown` in NixOS.
