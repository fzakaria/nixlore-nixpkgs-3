From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod-5.5.0.0 does not build with unstable
Date: Thu, 02 Jun 2016 11:16:20 +0000
Message-ID: <15922.c223263064@nixpkgs.nixlore.dev>
In-Reply-To: <15922@nixpkgs.nixlore.dev>
References: <15922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15922#issuecomment-223263064
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe haskell build failures are typically regarded as upstream issues.
EDIT: in this case, it looks like the package is just broken, so there's nothing to be done in nixpkgs except mark it as such and wait for upstream to patch it.
