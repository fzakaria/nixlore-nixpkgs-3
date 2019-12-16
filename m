From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starfish: disable due to incompatible dependencies
Date: Mon, 16 Dec 2019 20:59:37 +0000
Message-ID: <75744.c566240607@nixpkgs.nixlore.dev>
In-Reply-To: <75744@nixpkgs.nixlore.dev>
References: <75744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75744#issuecomment-566240607
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabling until it's compatible with the rest of python-modules

python-dateutil I feel fine patching, as that seems more to be a low upper-bound issue. scikit-image, i think is a blocker for this package.
