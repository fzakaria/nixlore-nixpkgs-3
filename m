From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Thu, 19 Jul 2018 11:54:29 +0000
Message-ID: <43679.c406250212@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-406250212
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for telling me (what happened to hydra mailing maintainers on failures?)

I can imagine that it has something to do with the "tune" variable. I've only tested the x86 option and only on one cpu. Is it possible to determine which architecture that hydra runner is using?

@GrahamcOfBorg build ntl
