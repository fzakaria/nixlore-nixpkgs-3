From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages multiprocessing: remove package
Date: Tue, 15 Sep 2015 12:08:43 +0000
Message-ID: <9873.c140369093@nixpkgs.nixlore.dev>
In-Reply-To: <9873@nixpkgs.nixlore.dev>
References: <9873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9873#issuecomment-140369093
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus There have been more changes since the current version in nixpkgs, so I suppose a version bump would require some testing. Since I'm not using inginious myself, I decided not to bump the version. But perhaps you would like to test with the latest version/commit and make the bump yourself? Until then, I think we could remove the dependency on multiprocessing like this and have one less error on Hydra :-)
