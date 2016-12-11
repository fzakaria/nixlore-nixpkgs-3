From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use minimal python to bootstrap clang
Date: Sun, 11 Dec 2016 18:35:06 +0000
Message-ID: <21078.c266298686@nixpkgs.nixlore.dev>
In-Reply-To: <21078@nixpkgs.nixlore.dev>
References: <21078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21078#issuecomment-266298686
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason why I would like this is to reduce the set of packages that only cause rebuilds on darwin.
