From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scikit-learn build failed
Date: Fri, 13 Jul 2018 10:10:35 +0000
Message-ID: <43466.c404789892@nixpkgs.nixlore.dev>
In-Reply-To: <43466@nixpkgs.nixlore.dev>
References: <43466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43466#issuecomment-404789892
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue. Check whether upstream has fixed this. We could disable the test for now. If I recall correctly our `scikitlearn` expression is without maintainer. I suggest opening a PR to solve this.
