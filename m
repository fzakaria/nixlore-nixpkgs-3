From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Wed, 15 May 2019 08:44:55 +0000
Message-ID: <61114.c492564212@nixpkgs.nixlore.dev>
In-Reply-To: <61114@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#issuecomment-492564212
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mirrored the structure of Haskell/Idris/Lua/Python for the with-packages naming, so I think that's the right location. And yes, Hydra will not look into `passthru`  for things to build, so we have to expose it explicitly.
