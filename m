From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow is broken.
Date: Tue, 29 May 2018 09:53:17 +0000
Message-ID: <41163.c392720079@nixpkgs.nixlore.dev>
In-Reply-To: <41163@nixpkgs.nixlore.dev>
References: <41163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41163#issuecomment-392720079
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like that we build tensorflow ourselves, but it also needs to be maintainable. @jyp , if you think the Bazel build is outside your scope but you are willing to add a complementing wheel based solution, then please re-add it. I think in this case it is more important we have a working solution than a preferred solution.
