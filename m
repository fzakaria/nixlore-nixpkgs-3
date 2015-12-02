From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python spyder: 2.3.7 -> 2.3.8
Date: Wed, 02 Dec 2015 11:28:22 +0000
Message-ID: <11389.c161266486@nixpkgs.nixlore.dev>
In-Reply-To: <11389@nixpkgs.nixlore.dev>
References: <11389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11389#issuecomment-161266486
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.spyder is not working due to python2.7 dependencies propagated into environment, I have yet to figure out what's going on.
