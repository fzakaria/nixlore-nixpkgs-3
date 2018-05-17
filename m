From: "sheganinans" <sheganinans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul: 0.8 -> 0.10
Date: Thu, 17 May 2018 22:26:47 +0000
Message-ID: <39317.c390033551@nixpkgs.nixlore.dev>
In-Reply-To: <39317@nixpkgs.nixlore.dev>
References: <39317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39317#issuecomment-390033551
X-GitHub-Login: sheganinans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that Carnix seems to be the right direction in the future but I'm not sure if such a huge default.nix file is the right way to go in the current moment.

If there was some way to factor out the shared nix expressions out into their own files and then have the Pijul default.nix file reference the default.nix files that it depends on, cleaning up the main Pijul default.nix, that would be the correct solution.

I am very excited about the future of Carnix and what it will accomplish for the nix/rust ecosystem, having all of crates.io automagically built by Carnix, similarly to how Nix currently packages Haskell libraries and binaries is absolutely "The Right Thing (tm)" but this PR seems to be a bit unwieldy for a rather simple version bump. 

Either way, I think that waiting for 0.10.1 would be the right thing to do as well, since it includes an important bugfix.
