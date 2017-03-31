From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-packages: add flask-openid package and dependencies
Date: Fri, 31 Mar 2017 18:56:33 +0000
Message-ID: <24458.c290799105@nixpkgs.nixlore.dev>
In-Reply-To: <24458@nixpkgs.nixlore.dev>
References: <24458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24458#issuecomment-290799105
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this PR is actually a result of my intention to package Flask-AppBuilder (which does have some sensible tests), but Flask-AppBuilder's requirements pinning specific versions of Flask-SQLAlchemy and Flask-Login would seem to make that tricky - the question is whether there is any value in sharing the parts of that branch that were usable...? (namedly the Flask-OpenID package & deps - issue is that I'm not actually a user of the openid parts myself)

Or with the advent of `pypi2nix` is there less value in the presence of "randomly useful" packages in nixpkgs?

(I could of course make a bigger effort at tracking down `python3-openid`'s test dependencies...)
