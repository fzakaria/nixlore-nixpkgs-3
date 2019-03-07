From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] fix buildbot
Date: Thu, 07 Mar 2019 18:19:52 +0000
Message-ID: <56447.c470637427@nixpkgs.nixlore.dev>
In-Reply-To: <56447@nixpkgs.nixlore.dev>
References: <56447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56447#issuecomment-470637427
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those tests failed randomly on Hydra, so I disabled them for release-18.03 in https://github.com/NixOS/nixpkgs/commit/31e932c0d410a4d4a31c6737c25c0557dea1c72c 
It would be nice if maintainers fixed that properly on master and future release-19.03. Example of this problem on trunk is:
https://hydra.nixos.org/build/83000720
cc @makefu
