From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] haskell: add core libraries logic to remove need for global package db
Date: Sat, 28 Jul 2018 23:08:53 +0000
Message-ID: <43300.c408640513@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300#issuecomment-408640513
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly have no idea how to fix the ```unknown package: rts```. Any debugging points to it being some sort of Cabal thing. I filed an issue here: https://github.com/haskell/cabal/issues/5445. Does anyone else have experience with using ```-no-global-package-db```?
