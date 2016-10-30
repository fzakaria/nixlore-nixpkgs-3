From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update beamPackages.hex to 0.14.0
Date: Sun, 30 Oct 2016 21:16:45 +0000
Message-ID: <19994.c257179883@nixpkgs.nixlore.dev>
In-Reply-To: <19994@nixpkgs.nixlore.dev>
References: <19994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19994#issuecomment-257179883
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really expecting breakage, but the ecosystem is way more convoluted than it needs to be at the moment. I suggest that you run `nix-build -A beamPackages` in the root and see what happens. It takes a bit of time, but builds every package. If this doesn't break anything, you are golden if it does then try the same command on a bare master. If it passes there then this introduces some breakage that you should fix.
