From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.exa fails to compile on macOS
Date: Wed, 28 Feb 2018 19:23:44 +0000
Message-ID: <36140.c369352983@nixpkgs.nixlore.dev>
In-Reply-To: <36140@nixpkgs.nixlore.dev>
References: <36140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36140#issuecomment-369352983
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Looks like the `git` feature is the source of the breakage. If I disable that, it builds just fine. With exa's Makefile you can disable this just by using `make install FEATURES=`.~~

~~I don't suppose we could get `nixpkgs.exa` updated to allow for disabling the git feature?~~
