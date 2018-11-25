From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgresql-libpq fails to link on Darwin
Date: Sun, 25 Nov 2018 22:32:16 +0000
Message-ID: <50902.c441479863@nixpkgs.nixlore.dev>
In-Reply-To: <50902@nixpkgs.nixlore.dev>
References: <50902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50902#issuecomment-441479863
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That missing 

       librarySystemDepends = [ postgresql ];

line looks ominous. I'll investigate and see how things go on my friend's mac.
