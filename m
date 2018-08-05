From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest: do not store .pytest_cache in $out
Date: Sun, 05 Aug 2018 09:25:13 +0000
Message-ID: <40273.c410507239@nixpkgs.nixlore.dev>
In-Reply-To: <40273@nixpkgs.nixlore.dev>
References: <40273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40273#issuecomment-410507239
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the issue is still present (https://github.com/NixOS/nixpkgs/issues/44479):
```
nix-shell -p 'python3.withPackages(ps: with ps; [ cairocffi tinycss ])' -I nixpkgs=.
```
