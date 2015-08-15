From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages updates scipy and scikitlearn
Date: Sat, 15 Aug 2015 09:29:13 +0000
Message-ID: <9146.c131321835@nixpkgs.nixlore.dev>
In-Reply-To: <9146@nixpkgs.nixlore.dev>
References: <9146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9146#issuecomment-131321835
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In c3b7549 I disabled scikit-learn tests.

> Some tests in scikit-learn 0.16.1 fail with the new scipy 0.16 package.
> This is known upstream and should be fixed in the next release.
> scikit-learn/scikit-learn#5045
> 
> This commit disables the tests until the next scikit-learn release.
