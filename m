From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python wrappers broken on staging
Date: Sun, 30 Jul 2017 06:34:12 +0000
Message-ID: <27760.c318882164@nixpkgs.nixlore.dev>
In-Reply-To: <27760@nixpkgs.nixlore.dev>
References: <27760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27760#issuecomment-318882164
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That must be related to `nix-support/propagated-*` changes ecause our script that generates the wrappers uses it.
https://github.com/NixOS/nixpkgs/pull/27284

Looking at our script, I see it was changed in 8d76effc178747f0c8f456fe619c1b014736a6af.
