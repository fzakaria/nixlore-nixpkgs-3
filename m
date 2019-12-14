From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sympy: add antlr4 dep
Date: Sat, 14 Dec 2019 22:17:18 +0000
Message-ID: <75549.c565758035@nixpkgs.nixlore.dev>
In-Reply-To: <75549@nixpkgs.nixlore.dev>
References: <75549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75549#issuecomment-565758035
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately there's a mismatch in abstractions between nix and python packages, in which this scenario doesn't have a great solution.

The most proper course of action would be include the related antlr4 package in the environment in which you need it.
