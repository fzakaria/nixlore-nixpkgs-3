From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ColanderAlchemy: fix build by pinning to colander 1.6.0
Date: Wed, 24 Apr 2019 08:52:11 +0000
Message-ID: <59975.r229977269@nixpkgs.nixlore.dev>
In-Reply-To: <59975@nixpkgs.nixlore.dev>
References: <59975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59975#pullrequestreview-229977269
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can't do this for Python packages as having mutiple versions of the same package in `$PYTHONPATH` is not supported.
