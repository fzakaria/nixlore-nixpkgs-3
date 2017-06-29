From: "instantepiphany" <instantepiphany@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plamashell does not load correctly [latest 17.03]
Date: Thu, 29 Jun 2017 06:42:44 +0000
Message-ID: <25087.c311876854@nixpkgs.nixlore.dev>
In-Reply-To: <25087@nixpkgs.nixlore.dev>
References: <25087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25087#issuecomment-311876854
X-GitHub-Login: instantepiphany
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just hit me as well, I had installed "spectacle" to take a screenshot, it pulled in some QT libraries and `nix-env -e spectacle` let plasma start correctly again. 

I am mostly commenting just to help this issue be more visible in google, but is this worth documenting in the manual? I guess the subset of users that have their channel set to unstable while their system is set to stable might not be that large.
