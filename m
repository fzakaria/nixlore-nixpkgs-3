From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Sun, 18 Dec 2016 20:08:13 +0000
Message-ID: <15339.c267843201@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-267843201
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about *not* stripping everything by default, and instead calculating dependencies on stripped binaries but keeping the originals?

So build time dependencies will not be part of the dependency graph that way, hopefully.
