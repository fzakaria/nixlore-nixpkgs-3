From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell generic-builder: Fix package conf handling
Date: Wed, 29 Jan 2020 08:18:06 +0000
Message-ID: <78738.c579644596@nixpkgs.nixlore.dev>
In-Reply-To: <78738@nixpkgs.nixlore.dev>
References: <78738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78738#issuecomment-579644596
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and another change of behavior is how now *all* directories in `dynamic-library-dirs` are being checked for dynamic libraries instead of just the first one. Because of this I just had to push a fix for when such a directory is empty
