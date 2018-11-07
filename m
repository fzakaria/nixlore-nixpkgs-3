From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Wed, 07 Nov 2018 13:47:56 +0000
Message-ID: <49721.c436628007@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-436628007
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump. I should also add this this PR will enable "auto-install" of extensions which should make https://github.com/NixOS/nixpkgs/pull/49807 much easier. This package should be ready for merge. No python 27, 3+ support was lost. Only separated to allow upgrade of package and easy removal of 27 support in the future.
