From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Mon, 08 Feb 2016 14:27:47 +0000
Message-ID: <7701.c181395055@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-181395055
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I can't speak for the Darwin side of things, but I think the NixOS side is almost ready to go. The only mass-rebuilding fixes still needed are #12746 and some things that are already in staging. I have been running KDE 5 on my machine from the closure-size branch for the last two weeks with everything working except the occasional package-specific fix.
