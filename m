From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH
Date: Fri, 12 Jul 2019 11:27:39 +0000
Message-ID: <64634.c510852088@nixpkgs.nixlore.dev>
In-Reply-To: <64634@nixpkgs.nixlore.dev>
References: <64634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64634#issuecomment-510852088
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5) should simply not be done.

I've updated the commit message. Yes, we could use `NIX_PYTHON_SCRIPT_NAME` but I won't to test a bit more with `exec -a`, whether it really really does not work.
