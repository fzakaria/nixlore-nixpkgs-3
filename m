From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox is broken
Date: Thu, 10 Dec 2015 11:04:39 +0000
Message-ID: <11594.c163579859@nixpkgs.nixlore.dev>
In-Reply-To: <11594@nixpkgs.nixlore.dev>
References: <11594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11594#issuecomment-163579859
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this before (https://github.com/madjar/nox/issues/19), this is a locale problem (plus the fact that click is not tolerant at all with locale problems).

The reason nox is fails is the same reason that perls gives a warning: locale is not set correctly.
