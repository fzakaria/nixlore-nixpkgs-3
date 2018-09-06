From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficult to override the `Cabal` version used for setup.hs
Date: Thu, 06 Sep 2018 19:18:11 +0000
Message-ID: <46166.c419210654@nixpkgs.nixlore.dev>
In-Reply-To: <46166@nixpkgs.nixlore.dev>
References: <46166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46166#issuecomment-419210654
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but then you run into infinite recursion issues where you have to explicitly filter out your custom Cabal and its dependencies
