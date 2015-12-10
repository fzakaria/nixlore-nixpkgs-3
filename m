From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox is broken
Date: Thu, 10 Dec 2015 15:34:10 +0000
Message-ID: <11594.c163660526@nixpkgs.nixlore.dev>
In-Reply-To: <11594@nixpkgs.nixlore.dev>
References: <11594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11594#issuecomment-163660526
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon That is a valid position. Sadly, the creator of the click library, which handles command line parsing and output in click does not agree with this (mostly because guessing in the face of ambiguity can be even worst).

I'm not sure if I'll use click on my next project, but for now, all I can do is urge you to look into your locale configuration problem.
