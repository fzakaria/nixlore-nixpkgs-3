From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sat, 14 Jun 2014 07:23:14 +0000
Message-ID: <2821.c46080792@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46080792
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mathnerd314 while that is strictly true, in practice it doesn't matter a whole lot. Changing one number is ok, plus you get to pick any number > 2^31 so collision is not super likely.

@rickynils not having to pick a uid but having the option if necessary is more fun :-)
