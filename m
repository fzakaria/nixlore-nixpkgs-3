From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: pip collision
Date: Fri, 07 Oct 2016 21:11:29 +0000
Message-ID: <19327.c252362152@nixpkgs.nixlore.dev>
In-Reply-To: <19327@nixpkgs.nixlore.dev>
References: <19327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19327#issuecomment-252362152
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is not the bootstrapped pip. It's a collision between the pip that comes with Python 3, and the pip that's in the package in `python-packages.nix`. But with bootstrapped binaries that might indeed be a good idea. In this case setting the priority is sufficient.
