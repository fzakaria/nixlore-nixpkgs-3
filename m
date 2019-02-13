From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.testpath: build from src instead of pre-built binary
Date: Wed, 13 Feb 2019 11:16:01 +0000
Message-ID: <55492.c463160508@nixpkgs.nixlore.dev>
In-Reply-To: <55492@nixpkgs.nixlore.dev>
References: <55492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55492#issuecomment-463160508
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a flit package, and therefore a wheel was uploaded. Flit nowadays supports generating setuptools `setup.py`. I suggest to keep it as it was, or, perform a flit build instead.
