From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.gevent broken since upgrading to Python 2.7.9
Date: Sat, 23 May 2015 12:36:47 +0000
Message-ID: <5782.c104888863@nixpkgs.nixlore.dev>
In-Reply-To: <5782@nixpkgs.nixlore.dev>
References: <5782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5782#issuecomment-104888863
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

42d9fe8b09768b59ac55c2a3aaeea1174eaa393a upgrades gevent, @ocharles could you test again? I'd love to be able to reproduce this, then I can go fix boto if it's still a problem :)
