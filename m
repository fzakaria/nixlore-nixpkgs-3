From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.tensorflow-tensorboard: 1.7.0 -> 1.9.0
Date: Wed, 01 Aug 2018 19:46:18 +0000
Message-ID: <42783.c409698467@nixpkgs.nixlore.dev>
In-Reply-To: <42783@nixpkgs.nixlore.dev>
References: <42783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42783#issuecomment-409698467
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I tried to update to tensorflow 1.9.0, but unfortunately it does not work. It has a dependency on setuptools <=39.1.0. But, apparently, setuptools has a special status and we can't install an older version along the current one. I am out of ideas.
