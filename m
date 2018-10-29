From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Mon, 29 Oct 2018 10:52:30 +0000
Message-ID: <49366.c433867129@nixpkgs.nixlore.dev>
In-Reply-To: <49366@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#issuecomment-433867129
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting to see that there are people who want to use this package and integrate it into Nixpkgs!

But, I want to raise a big warning: dydisnix is by far not as mature as the core toolset: disnix. It should not be considered as reliable or usable. For example: it lacks the same quality level in terms of documentation and code compared to the core package. Originally, the package was developed for a research paper under enormous time pressure.

Moreover, dydisnix has no decent end-user documentation, aside from a simple README.md, and it has never been used for production deployments (at least not by me). 

Furthermore, I also have not made any commitments in providing stable interfaces of the APIs and command-line tools.

Although I'm occasionally working on Disnix and the extensions, including dydisnix, it still requires some work and stabilization effort to create an initial 0.1 release. This is why I have not created any releases yet!

I don't mind that this change gets integrated into Nixpkgs, but we somehow need to remind potential users that dydisnix is a highly experimental prototype that is subject to major changes!
