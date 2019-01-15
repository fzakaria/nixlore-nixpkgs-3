From: "hsenag" <hsenag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Tue, 15 Jan 2019 12:19:18 +0000
Message-ID: <53433.c454373483@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-454373483
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on fixing the MonadFail issue (and will then release a new version to hackage).

I also reproduced the darcs.1 error using your commit, I will take a closer look once I've dealt with MonadFail. I'm guessing it's something like a new Cabal version triggering it.
