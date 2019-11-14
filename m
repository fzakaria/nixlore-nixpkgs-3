From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Thu, 14 Nov 2019 20:02:56 +0000
Message-ID: <73145.c554055735@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145#issuecomment-554055735
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `wrapGAppsHook` only needed for GTK 3 applications? If we don't apply it to all applications that use wxGTK, will this PR cause regressions for the applications that used to use GTK 2? It seems infeasible to fix all the applications affected by this PR right now, since there are over 100 of them.
