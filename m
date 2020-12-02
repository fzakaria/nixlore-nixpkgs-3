From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-opengl: fix dynamic loading of libraries
Date: Wed, 02 Dec 2020 12:05:22 +0000
Message-ID: <87281.c737188508@nixpkgs.nixlore.dev>
In-Reply-To: <87281@nixpkgs.nixlore.dev>
References: <87281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87281#issuecomment-737188508
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm alive! (Just got a 3D printer in May and that's been taking up all my hacking time ;))

1. Yeah, this is still necessary, this makes guile-opengl be able to use the openGL libraries, whereas #88720 just makes guile use the compiled files (which without #88720 we compile when we make a guile package, but never use, so the user's guile compiles the .scm files too, which is just wasted effort)

2. @bsima that's excellent, I think I had one when I was doing this, but it's lost so I'm happy to hear that you have one.
