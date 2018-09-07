From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python36: Problem using Pillow
Date: Fri, 07 Sep 2018 22:16:44 +0000
Message-ID: <46314.c419580662@nixpkgs.nixlore.dev>
In-Reply-To: <46314@nixpkgs.nixlore.dev>
References: <46314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46314#issuecomment-419580662
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I misunderstood docs that were floating around, or the docs were wrong; this actually works: `nix-shell -p python36Packages.pillow `. 

Maybe the issue in my nix expression is that the pip package i'm building doesn't see the nix python package (pillow).
