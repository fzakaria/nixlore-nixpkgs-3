From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing tests for Google Compute Engine
Date: Thu, 21 Dec 2017 18:56:08 +0000
Message-ID: <32944.c353429108@nixpkgs.nixlore.dev>
In-Reply-To: <32944@nixpkgs.nixlore.dev>
References: <32944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32944#issuecomment-353429108
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Upstream `setup.py` does not define how to test the package. Before #32244 setuptools interpreted this as "there are no tests", and after as "run `python -m unittest`". Upstream has tests, but they are based on `py.test` and they were not enabled in Nixpkgs. AFAIR I tried to enable them but did not succeed fast enough, so I kept it untested.
