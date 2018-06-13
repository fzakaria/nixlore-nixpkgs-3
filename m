From: "lamdor" <lamdor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-cli: 0.10.17 -> 2.0.27
Date: Wed, 13 Jun 2018 14:28:34 +0000
Message-ID: <36528.c396957801@nixpkgs.nixlore.dev>
In-Reply-To: <36528@nixpkgs.nixlore.dev>
References: <36528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36528#issuecomment-396957801
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I agree that this will be painful to maintain. The way I created them was a lot of checking pypi.org for packages and figuring out the dependencies from there. It took a few hours. I would've liked to have to tried pypi2nix, but I also couldn't get it to work, but I'm a python noob.

I'll come back to this and see figure out some path forward.
