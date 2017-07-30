From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-deluge-1.3.13 does not install
Date: Sun, 30 Jul 2017 05:41:57 +0000
Message-ID: <27757.c318880223@nixpkgs.nixlore.dev>
In-Reply-To: <27757@nixpkgs.nixlore.dev>
References: <27757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27757#issuecomment-318880223
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've once added a comment to the attribute in `all-packages.nix` stating what should happen:
```
deluge = python2Packages.deluge; # Package should be moved out of python-packages.nix
```
