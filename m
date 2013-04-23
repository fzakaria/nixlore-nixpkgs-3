From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Tue, 23 Apr 2013 18:23:10 +0000
Message-ID: <310.c16876751@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-16876751
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand why these kind of problems cannot be resolved with a version option and appropriate conditions above the .nix file only when necessary. :confused: 
I have previously managed to handle different builds of a same package with differing buildInputs and configuration options by simply toggling a boolean in all-packages.nix, why can't the version information act the same way with current code?
If this is specific to the version information (I thinked it was an optional one), what makes it more or less valuable in terms of consequences than any other information making a package differ from it's default build?
