From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Android Open Source Project
Date: Thu, 22 Dec 2016 02:23:36 +0000
Message-ID: <21222.c268701722@nixpkgs.nixlore.dev>
In-Reply-To: <21222@nixpkgs.nixlore.dev>
References: <21222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21222#issuecomment-268701722
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, are you sure that one works? It can't find ncurses, it seems.

Edit: Ahh, it wants ncurses 5. Now it can't find libtinfo... ncurses should create a symlink for libtinfo. Submitted in #21350.
