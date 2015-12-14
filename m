From: "Bevaz" <Bevaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: create symlinks to gcc lib & include in ccache-links directory
Date: Mon, 14 Dec 2015 09:17:10 +0000
Message-ID: <11566.c164385720@nixpkgs.nixlore.dev>
In-Reply-To: <11566@nixpkgs.nixlore.dev>
References: <11566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11566#issuecomment-164385720
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIC, stdenv uses the native ls on BSD platforms; we don't have a pure stdenv on that system.

Fixed using `ls | grep -vw bin`
