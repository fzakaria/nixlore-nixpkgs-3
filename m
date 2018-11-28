From: "bencef" <bencef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo window freezes on startup
Date: Wed, 28 Nov 2018 12:23:13 +0000
Message-ID: <49375.c442428665@nixpkgs.nixlore.dev>
In-Reply-To: <49375@nixpkgs.nixlore.dev>
References: <49375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49375#issuecomment-442428665
X-GitHub-Login: bencef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a 32bit image with the 32 VM still works.
The only suspect change I see in the logs is the `mesa` -> `libGLU_combined` move in 0acec7e984ff38b7a296a459ba4b539a3b719c1b

BTW I do see the windows when it starts up, and can even move them around.  They are just solid black.
