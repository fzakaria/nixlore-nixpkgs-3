From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: fix keyboard/pointer grabbing bugs
Date: Fri, 11 Aug 2017 18:16:05 +0000
Message-ID: <27917.c321883407@nixpkgs.nixlore.dev>
In-Reply-To: <27917@nixpkgs.nixlore.dev>
References: <27917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27917#issuecomment-321883407
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gtk3 version indeed doesn't have that problem. Still the current default version is gtk2 and even if that were to change, it should either work or be dropped.

Those patches fix the problem for me and other users of alternative WMs, _now_. We will drop the patches anyway, once the official fix arrives. But maybe the already accepted patch will do the trick alone .. can you tell me which one you meant? @jtojnar
