From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Fri, 18 Oct 2019 15:14:18 +0000
Message-ID: <71291.c543791719@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-543791719
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to chime in on this, there is also [Pebble](https://github.com/letsencrypt/pebble). Back then when writing the initial implementation of the ACME test, Pebble was pretty much WIP. Since some time has passed, maybe it makes sense to re-evaluate and use Pebble instead, because it should reduce much of the complexity involved.
