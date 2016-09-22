From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Thu, 22 Sep 2016 06:38:36 +0000
Message-ID: <14634.c248824379@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-248824379
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that is the version of the package manager. I need to know the version of the packages repository, that is, this repository. If you are on NixOS, you can run
```
nixos-version
```
Otherwise,
```
nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion)
```
