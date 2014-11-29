From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: add fig
Date: Sat, 29 Nov 2014 21:17:44 +0000
Message-ID: <5151.c64965645@nixpkgs.nixlore.dev>
In-Reply-To: <5151@nixpkgs.nixlore.dev>
References: <5151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5151#issuecomment-64965645
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric, ok i looked again, there are too many dependencies to repace here for my taste, and i don't agree with your solution here, every sed is more fragile here and making a patch for this is even more insane, so we do with overriding or i won't merge this until better solution is found. I could generate a new dependency file using pypi2nix, but this seems redundant for such simple package.

On the other hand i would like to help you with wheels ;)
