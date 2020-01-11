From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: don't propagate Python bindings
Date: Sat, 11 Jan 2020 08:42:40 +0000
Message-ID: <77474.c573296377@nixpkgs.nixlore.dev>
In-Reply-To: <77474@nixpkgs.nixlore.dev>
References: <77474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77474#issuecomment-573296377
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has existed since about 2015, 38313d5d877fc421d1381971051107e4b03dc40d, which was when multiple outputs was introduced (https://github.com/NixOS/nixpkgs/pull/7701).

Nowadays the Python bindings are in `python-packages.nix` and packages should use those. Not all of them work that way though.
