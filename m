From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidiarp: init at 0.6.5
Date: Tue, 17 Mar 2020 20:47:03 +0000
Message-ID: <82795.c600288971@nixpkgs.nixlore.dev>
In-Reply-To: <82795@nixpkgs.nixlore.dev>
References: <82795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82795#issuecomment-600288971
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do the checks reveal that I need to correct the sha256? It builds for me OK locally, but I'm not sure it aligns with the rev being used. Should it?
> 
> Using `nix-build -A foo.src --check` might also work.

Nice. I need to remember that!

I'll push up with the corrected hash.
