From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages updates scipy and scikitlearn
Date: Mon, 10 Aug 2015 18:34:24 +0000
Message-ID: <9146.c129558975@nixpkgs.nixlore.dev>
In-Reply-To: <9146@nixpkgs.nixlore.dev>
References: <9146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9146#issuecomment-129558975
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are indeed some tests in scikit-learn 0.16.0 that fail with scipy 0.16.
https://github.com/scikit-learn/scikit-learn/issues/5045

scikit-learn 0.16.1 is the latest release, but that version has the same issues.
