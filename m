From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_7: broken build on darwin
Date: Thu, 25 Aug 2016 21:33:56 +0000
Message-ID: <17968.c242548383@nixpkgs.nixlore.dev>
In-Reply-To: <17968@nixpkgs.nixlore.dev>
References: <17968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17968#issuecomment-242548383
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mstone/nixpkgs/commit/73e79b298a26618c86e89c6dbc7b6a1ab4bf114c may fix this problem for you, though you may also wind up needing something like https://github.com/mstone/nixpkgs/commit/fc288790da4191225a80db2be9d3c229091c859f to get a functional set of go commands on darwin.
