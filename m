From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.withPackages: propagatedBuildInputs don't populate site-packages
Date: Wed, 21 Aug 2019 18:05:14 +0000
Message-ID: <67211.c523582456@nixpkgs.nixlore.dev>
In-Reply-To: <67211@nixpkgs.nixlore.dev>
References: <67211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67211#issuecomment-523582456
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I assume, it is wrong to assume that `propagatedBuildInputs` will ever be propagated to `.withPackages` environment? It isn't urgent, I'll change to `question` then.
