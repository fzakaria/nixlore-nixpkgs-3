From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.idris standard libraries are missing from the derivation
Date: Fri, 27 Mar 2015 17:46:38 +0000
Message-ID: <7014.c87030520@nixpkgs.nixlore.dev>
In-Reply-To: <7014@nixpkgs.nixlore.dev>
References: <7014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7014#issuecomment-87030520
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I don't know much about Idris, so take my opinions on this matter with a gain of salt, but I reckon that making it compile is the first step to getting the code tested. If people cannot build Idris with recent version of its dependencies, how are they going to discover whether it works or not?

Anyway, I'll add the missing version of blaze and friends so that we can build the current version in Nix.
