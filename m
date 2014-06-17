From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv no longer builds on darwin due to PR #2798
Date: Tue, 17 Jun 2014 20:12:15 +0000
Message-ID: <2982.c46358772@nixpkgs.nixlore.dev>
In-Reply-To: <2982@nixpkgs.nixlore.dev>
References: <2982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2982#issuecomment-46358772
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needless to say, if Nix wants active darwin contributors (like myself), then we need a better solution than "It worked on Hydra, people can just download binaries built by an older system".  Meanwhile, I can't continue working on `nixpkgs` until I spend the next few days fixing the damage -- and I won't have time to do this since I'm at OPLSS for the next two weeks.

I would rather have collaborated with you on this before it got merged to `master`.  I'm happy to work with you to fix any and all darwin problems; but having those problems be on master greatly impacts my ability to work on and push other fixes that I now have in my queue.
