From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cachix breaks `nix-env -qaP` (missing override attribute)
Date: Thu, 18 Jul 2019 08:36:31 +0000
Message-ID: <65007.c512721500@nixpkgs.nixlore.dev>
In-Reply-To: <65007@nixpkgs.nixlore.dev>
References: <65007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65007#issuecomment-512721500
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the issue:
```
$ nix-env -f https://github.com/NixOS/nixpkgs/archive/1036dc664169b32613ec11b58cc1740c7511a340.tar.gz -qaP
```
Note the commit I fetch matches the Nixpkgs in which you have the issue.

cc @domenkozar
