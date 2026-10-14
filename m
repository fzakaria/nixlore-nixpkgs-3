From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 14 Oct 2026 14:15:43 +0000
Message-ID: <563493.c6170451289@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#issuecomment-6170451289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014141543.dkwUA92QNzkAWeD8XLK0PATlZBvvjft63JyPRckkXes@z>

I think my plan right now is to package fastmcp 4.1.0 in the music-assistant PR https://github.com/NixOS/nixpkgs/pull/568727 and update there also all other users to avoid having to carry multiple fastmcp versions. Music Assistant is probably the hardest do update package that uses it from all of the mcp servers.
Unless someone else feels strongly about doing it somehow differently.
