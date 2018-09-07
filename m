From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (haskell.packages.ghc802.ghc): (fix llvm dependency)
Date: Fri, 07 Sep 2018 02:11:05 +0000
Message-ID: <33045.c419297975@nixpkgs.nixlore.dev>
In-Reply-To: <33045@nixpkgs.nixlore.dev>
References: <33045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33045#issuecomment-419297975
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I believe that the versions are pretty strongly tied because of how llvm is used (I'm not very knowledgeable about the internals). We could test it out with a more recent version, but perhaps it would be better to just disable llvm for ghc 8.0 altogether?
