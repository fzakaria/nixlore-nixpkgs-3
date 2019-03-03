From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix builds for pythonPackages.azure-mgmt-*
Date: Sun, 03 Mar 2019 09:53:53 +0000
Message-ID: <52550.c469006544@nixpkgs.nixlore.dev>
In-Reply-To: <52550@nixpkgs.nixlore.dev>
References: <52550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52550#issuecomment-469006544
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems, the `azure-mgmt-*` builds are still failing: https://hydra.nixos.org/build/89652010 https://hydra.nixos.org/build/89671586

Haven't tested the fixes in this PR with the newer version, but should basically work ...
