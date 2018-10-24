From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor another ~100 package from python-packages.nix -> python-modules
Date: Wed, 24 Oct 2018 16:29:01 +0000
Message-ID: <48633.c432729985@nixpkgs.nixlore.dev>
In-Reply-To: <48633@nixpkgs.nixlore.dev>
References: <48633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48633#issuecomment-432729985
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, nixpkgs-update doesn't need the derivation to use `fetchPypi`. In fact, here is one using fetchFromGitHub: https://github.com/NixOS/nixpkgs/pull/49037/files
