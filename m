From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add fkill-cli
Date: Sat, 10 Nov 2018 03:15:17 +0000
Message-ID: <49308.c437554105@nixpkgs.nixlore.dev>
In-Reply-To: <49308@nixpkgs.nixlore.dev>
References: <49308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49308#issuecomment-437554105
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not get `nix-build -A nodePackages.fkill` to run; it couldn't find the package.

I was able to do it last time, however, but I used a flag that I have since forgotten.

I assume the problem is with my setup (and `nix-build` knowing to use the current directory for nixpkgs), not with the package.
