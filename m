From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: create symlinks to gcc lib & include in ccache-links directory
Date: Thu, 10 Dec 2015 12:16:02 +0000
Message-ID: <11566.c163593622@nixpkgs.nixlore.dev>
In-Reply-To: <11566@nixpkgs.nixlore.dev>
References: <11566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11566#issuecomment-163593622
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ls from stdenv is used in this place instead of native one.

AFAIC, `stdenv` uses the native `ls` on BSD platforms; we don't have a pure `stdenv` on that system.
