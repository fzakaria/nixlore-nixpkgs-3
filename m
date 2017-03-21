From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: some packages don't propagate `python` causing "nix-shell -p" to fail
Date: Tue, 21 Mar 2017 15:11:43 +0000
Message-ID: <17679.c288109917@nixpkgs.nixlore.dev>
In-Reply-To: <17679@nixpkgs.nixlore.dev>
References: <17679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17679#issuecomment-288109917
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@olejorgenb I think all Python libraries are in `python-packages.nix` now and, they all use `buildPythonPackage` thereby propagating `python`. Therefore I am closing this issue. If you happen to notice any that has this issue, then please report it.
