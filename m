From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 01:36:31 +0000
Message-ID: <64952.r262762416@nixpkgs.nixlore.dev>
In-Reply-To: <64952@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#pullrequestreview-262762416
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you drop
* pythonPackages.pydot_ng: refactor fix broken build

#64462 is a more complete fix, but I'm not sure if it should be removed from nixpkgs
since it's dead https://github.com/NixOS/nixpkgs/pull/64462#issuecomment-510563072
