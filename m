From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x-updates status
Date: Fri, 18 Jul 2014 10:17:04 +0000
Message-ID: <3147.c49416071@nixpkgs.nixlore.dev>
In-Reply-To: <3147@nixpkgs.nixlore.dev>
References: <3147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3147#issuecomment-49416071
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra's Darwin GHC contains an ancient version of `Haddock` for reasons nobody understands: https://github.com/NixOS/nixpkgs/issues/2689. Hydra distributes Haddock 0.14.0, but it should distribute Haddock 2.14.2. My guess is that there is an impurity on one of the Hydra build machines. Users who have built GHC on Darwin themselves don't have that problem. I have no idea how to fix this, especially since I don't have access to the Hydra machines on a shell level.
