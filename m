From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luit: fix build on stdenv-updates branch with --disable-selective-werror
Date: Wed, 24 Jul 2013 03:29:51 +0000
Message-ID: <734.c21461569@nixpkgs.nixlore.dev>
In-Reply-To: <734@nixpkgs.nixlore.dev>
References: <734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/734#issuecomment-21461569
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Bjørn.  I reverted the changes and changed overrides.nix instead.  (The store hash didn't change.)
