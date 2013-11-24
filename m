From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Propagate cabal dependencies to user env
Date: Sun, 24 Nov 2013 13:07:23 +0000
Message-ID: <1240.c29154980@nixpkgs.nixlore.dev>
In-Reply-To: <1240@nixpkgs.nixlore.dev>
References: <1240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1240#issuecomment-29154980
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a problem with this approach: cabal install "package" without using a sandbox no longer works: http://lpaste.net/96132
