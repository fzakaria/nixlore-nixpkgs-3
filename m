From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Updating and adding all dependencies of future openstack sdk modules pull request
Date: Wed, 12 Sep 2018 13:06:21 +0000
Message-ID: <46531.c420640971@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531#issuecomment-420640971
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in no rush to get this into master so 1-2 weeks is fine. Just a side project I've been working on the package openstack. Thanks so much for your help!

Question relevant to this. From what I have gathered the long term goal with python is to move all of the packages into `python-modules`.  `python-packages.nix` still has many packages that have not been moved to `python-modules/....`. Many of these packages when moved will have to rebuild because they are using `fetchurl` instead of `fetchPypi` and are not updated to the current version. So massive rebuilds are inevitable for all of these packages right?
