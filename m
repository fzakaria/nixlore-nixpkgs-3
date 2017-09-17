From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clashes between Python 2 and Python 3 packages in `nix-shell`
Date: Sun, 17 Sep 2017 13:29:37 +0000
Message-ID: <29496.c330044293@nixpkgs.nixlore.dev>
In-Reply-To: <29496@nixpkgs.nixlore.dev>
References: <29496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29496#issuecomment-330044293
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect it is because of how nix-shell is manipulating the PYTHONPATH. 

Which is why the use of `nix-shell` like that is no longer recommended. The manual also shows examples on how to use `python.withPackages`. I recommend you use that instead.
