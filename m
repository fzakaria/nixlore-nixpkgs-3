From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Overhaul quicklisp-to-nix
Date: Fri, 01 Sep 2017 03:09:01 +0000
Message-ID: <28810.c326476218@nixpkgs.nixlore.dev>
In-Reply-To: <28810@nixpkgs.nixlore.dev>
References: <28810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28810#issuecomment-326476218
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I took the (potentially?) contentious stance that lispPackages should be about lisp code and we shouldn't be building the executables provided by lisp systems.  I believe that executables provided by lispPackages (such as stumpwm) should be in their own nix package.
