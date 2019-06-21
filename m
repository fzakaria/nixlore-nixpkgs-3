From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graalvm: rc15->19.0.0
Date: Fri, 21 Jun 2019 08:41:17 +0000
Message-ID: <61475.c504344640@nixpkgs.nixlore.dev>
In-Reply-To: <61475@nixpkgs.nixlore.dev>
References: <61475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61475#issuecomment-504344640
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can look at doing that split, I assume the memory usage problem still needs fixing too?

To be honest, I don't thing I will have time to fix this until August. This is such a tedious and time-consuming compilation. Maybe 19.0.2 has some memory improvements, we could start by bumping the version and see if the new minor versions compiles more easily? That nix-support directory, probably it's there but I delete it in the installPhase, will need to research.
