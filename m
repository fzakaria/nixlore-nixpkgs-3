From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: `.hdevtools.sock' has an unsupported type
Date: Tue, 01 Jul 2014 11:34:28 +0000
Message-ID: <3148.c47645378@nixpkgs.nixlore.dev>
In-Reply-To: <3148@nixpkgs.nixlore.dev>
References: <3148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3148#issuecomment-47645378
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm doing `src = ./.` in my `default.nix` as per [your tutorial](http://ocharles.org.uk/blog/posts/2014-02-04-how-i-develop-with-nixos.html) :p I never thought what this line actually does though - does it say to nix that `.hdevtools.sock` is a nix config file for some reason?
