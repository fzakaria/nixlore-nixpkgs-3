From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Tue, 25 Jul 2017 18:54:42 +0000
Message-ID: <18194.c317836639@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-317836639
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently trying to fix this via: https://github.com/knedlsepp/nixpkgs/tree/fix-python3x-distutils
I'm doing it analogously to #19585. Looks good so far. Just checking if I also need to patch numpy.
