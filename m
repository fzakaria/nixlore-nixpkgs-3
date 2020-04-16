From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL Issues prevent Racket package installation
Date: Thu, 16 Apr 2020 12:24:23 +0000
Message-ID: <65337.c614619585@nixpkgs.nixlore.dev>
In-Reply-To: <65337@nixpkgs.nixlore.dev>
References: <65337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65337#issuecomment-614619585
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't reproduce on NixOS; suspecting that this is Darwin-specific. I also installed the `herbie` package, which I needed for unrelated reasons, without problems. Hope this helps narrow it down.
