From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clean up or refactor all-packages.nix
Date: Sat, 23 May 2015 05:20:34 +0000
Message-ID: <7866.c104846857@nixpkgs.nixlore.dev>
In-Reply-To: <7866@nixpkgs.nixlore.dev>
References: <7866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7866#issuecomment-104846857
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the sections are pretty arbitrary, I think just sorting the whole thing is not a great approach either. Frequently we often want to keep the same family of packages together for discovery reasons: if we have a package and 5 plugins for it, it makes sense that they are physically close to each other. Same for any kind of wrapper, language + libs, whatever.
