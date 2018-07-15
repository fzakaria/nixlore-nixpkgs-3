From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with package collisions
Date: Sun, 15 Jul 2018 18:07:52 +0000
Message-ID: <43573.c405107821@nixpkgs.nixlore.dev>
In-Reply-To: <43573@nixpkgs.nixlore.dev>
References: <43573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43573#issuecomment-405107821
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix can technically have multiple versions in one environment, however, Python can't really. Both you and scipy will see the same version of numpy.
