From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: replace liblapack by openblas
Date: Wed, 18 Dec 2019 06:52:54 +0000
Message-ID: <75823.c566893432@nixpkgs.nixlore.dev>
In-Reply-To: <75823@nixpkgs.nixlore.dev>
References: <75823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75823#issuecomment-566893432
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smaret I googled and found nothing to suggest that openblas gives performance improvements over lapack. I am sure you are right but do you have some evidence? A suite of performance tests? A reference? I found this: https://github.com/bmcage/odes/blob/master/ipython_examples/Performance%20tests.ipynb but have not tried running it yet. Maybe you know something better? Or maybe we can email the SUNDIALS mailing list?
