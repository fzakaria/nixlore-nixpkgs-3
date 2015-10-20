From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages updates scipy and scikitlearn
Date: Tue, 20 Oct 2015 15:25:33 +0000
Message-ID: <9146.c149601637@nixpkgs.nixlore.dev>
In-Reply-To: <9146@nixpkgs.nixlore.dev>
References: <9146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9146#issuecomment-149601637
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR now updates both scipy and scikit-learn. The scipy update caused some scikit-learn tests to fail. The current beta of scikit-learn upcoming new version fixes these issues. Therefore, scikit-learn is now updated also to that beta.

I've built locally with `nox review wip`.
