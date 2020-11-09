From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Mon, 09 Nov 2020 19:37:20 +0000
Message-ID: <81563.c724232901@nixpkgs.nixlore.dev>
In-Reply-To: <81563@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#issuecomment-724232901
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to help bring this forward.
Current PR is incompatible with fontconfig from `unstable`/`20.09`, so I rebased and bumped to Glimpse 0.2.0 in https://github.com/erictapen/nixpkgs/commit/8f5c54518a645becdcf46dd3e56c16ea28936e97.

So far this seems to run fine for me; No errors on startup, I was able to draw some basic stuff.

@ashkitten could you rebase and bump? I could also open a new PR if you'd like.
