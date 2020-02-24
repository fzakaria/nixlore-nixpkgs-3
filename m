From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Mon, 24 Feb 2020 11:26:53 +0000
Message-ID: <80552.c590276773@nixpkgs.nixlore.dev>
In-Reply-To: <80552@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#issuecomment-590276773
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we disable the tests for the time being? This would allow `astroquery` to be included in the next release. We can re-enable them once `hypothesis>=5.0` has been added to `nixpkgs`.
