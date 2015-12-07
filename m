From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: fix evaluation error on staging
Date: Mon, 07 Dec 2015 08:50:27 +0000
Message-ID: <11460.c162450733@nixpkgs.nixlore.dev>
In-Reply-To: <11460@nixpkgs.nixlore.dev>
References: <11460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11460#issuecomment-162450733
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, many thanks @vcunat - it wasn't entirely clear how to proceed with fixes on master that aren't in staging (maybe a note about this could be added in the documentation under "commit policy" https://nixos.org/nixpkgs/manual/#idm140737318588144 - this mentions that staging is meant to be merged into master but doesn't say anything about the other direction; I'll send a pull request with a suggested documentation update). Anyway I'll keep this in mind for the future.

I see that you also picked up and fixed the darwin locale evaluation error; I was gonna send that next, so double thanks!

Staging-small is now fully passing again on hydra, yay!
