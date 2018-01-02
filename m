From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: value is null while a set was expected, at linux/nvidia-x11/generic.nix
Date: Tue, 02 Jan 2018 14:27:28 +0000
Message-ID: <33234.c354777210@nixpkgs.nixlore.dev>
In-Reply-To: <33234@nixpkgs.nixlore.dev>
References: <33234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33234#issuecomment-354777210
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the 17.09 channel is not updating because of a failing test
https://hydra.nixos.org/build/66945420

In any case, you can upgrade using
```
nixos-rebuild switch -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/9fe81b5ac2bca0577042e43483096f50c46e4dbb.tar.gz
```
