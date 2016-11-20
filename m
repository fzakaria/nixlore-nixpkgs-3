From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django: have gis extensions only on linux
Date: Sun, 20 Nov 2016 21:38:46 +0000
Message-ID: <18198.c261807804@nixpkgs.nixlore.dev>
In-Reply-To: <18198@nixpkgs.nixlore.dev>
References: <18198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18198#issuecomment-261807804
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that gdal is fixed on darwin `nix-env -iA nixpkgs.ansible2` works for me without this pull request, so I suppose this can be closed without merging.
