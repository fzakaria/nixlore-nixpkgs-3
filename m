From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficult to override the `Cabal` version used for setup.hs
Date: Thu, 06 Sep 2018 19:22:09 +0000
Message-ID: <46166.c419211724@nixpkgs.nixlore.dev>
In-Reply-To: <46166@nixpkgs.nixlore.dev>
References: <46166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46166#issuecomment-419211724
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think with @matthewbauer's PR we would make Cabal the default setup depends for everything that didn't explicitly set it. With some overrides for Cabal itself then normal package set overrides would work perfectly.
