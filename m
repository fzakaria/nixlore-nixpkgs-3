From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add library function for building Stack projects.
Date: Thu, 17 Dec 2015 13:25:31 +0000
Message-ID: <11687.c165452538@nixpkgs.nixlore.dev>
In-Reply-To: <11687@nixpkgs.nixlore.dev>
References: <11687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11687#issuecomment-165452538
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I believe this function should be provided by `haskell.lib` from `pkgs/development/haskell-modules/lib.nix`, where other support functions live, too. 
2. User documentation in `doc/haskell-users-guide.md` feels highly desirable for that code.
