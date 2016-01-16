From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make rebar3-nix-bootstrap depend on erlang.
Date: Sat, 16 Jan 2016 18:10:43 +0000
Message-ID: <12429.c172239963@nixpkgs.nixlore.dev>
In-Reply-To: <12429@nixpkgs.nixlore.dev>
References: <12429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12429#issuecomment-172239963
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the base problem is fixed. There are few builds like [1] which I have been expecting to fail.

1: http://hydra.cryp.to/build/1554398
