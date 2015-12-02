From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python spyder: 2.3.7 -> 2.3.8
Date: Wed, 02 Dec 2015 15:46:55 +0000
Message-ID: <11389.c161340027@nixpkgs.nixlore.dev>
In-Reply-To: <11389@nixpkgs.nixlore.dev>
References: <11389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11389#issuecomment-161340027
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue, it's `pylint` propagated build input that propagated python2.7. Need to figure out how to solve this one properly.
