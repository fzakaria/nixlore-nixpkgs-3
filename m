From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Tue, 27 Nov 2018 20:43:19 +0000
Message-ID: <48494.c442209915@nixpkgs.nixlore.dev>
In-Reply-To: <48494@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#issuecomment-442209915
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use `bundlerApp` (which I also changed a bit), changed the `updateScript` to recommendations and made it an inline string following a pattern in nix-pin, nix-update-source, and gup, which locks down the versions of bundler and bundix it uses.
