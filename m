From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Tue, 24 May 2016 17:48:07 +0000
Message-ID: <15674.c221350170@nixpkgs.nixlore.dev>
In-Reply-To: <15674@nixpkgs.nixlore.dev>
References: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674#issuecomment-221350170
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're missing a semicolon :P. I was just in the process of doing precisely this myself, but I'm a nix (and Go) newb so I couldn't figure out how to test it. Would anyone be kind enough to link to or explain how to go about that? A "nix-build -A goPackages.syncthing" was throwing me all kinds of build errors, e.g. "undefined: xdr.Marshaller".
