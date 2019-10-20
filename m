From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasma-5: 5.16.5 -> 5.17.0
Date: Sun, 20 Oct 2019 23:30:52 +0000
Message-ID: <71232.c544304011@nixpkgs.nixlore.dev>
In-Reply-To: <71232@nixpkgs.nixlore.dev>
References: <71232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71232#issuecomment-544304011
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've actually noticed plasma's startuptime regress since using qt wrappers, not sure how that produces an overhead, but if you look at any of the screenshots of the vm tests it rarely draws the desktop upon completion. Not sure if a C++ startup script would assist in that regard.

@ttuegel, right it's essentially a rewrite. So the C++ files should probably be substituted with rewritten one's during the build, if that's the route chosen.
