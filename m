From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 21:30:59 +0000
Message-ID: <2689.c60002265@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60002265
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the recent Hydra upgrade, I would have imagined any such stale binary to go away. I don't know where it would ever be getting such a version, I don't think 0.14 was even a released thing (this is 2002 timeline). Could it be some stupid packaging error (through homebrew or whatever) and it should actually say 2.14? Doesn't explain the flag bug…
