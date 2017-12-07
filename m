From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS tests fail to run locally with unstable Nix
Date: Thu, 07 Dec 2017 20:00:27 +0000
Message-ID: <22868.c350078020@nixpkgs.nixlore.dev>
In-Reply-To: <22868@nixpkgs.nixlore.dev>
References: <22868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22868#issuecomment-350078020
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this is fixed for me in the latest nixpkgs.
```
$ nix --version
nix (Nix) 1.12pre4911_b30d1e7
```
Running a test results in no errors:
```
nix build -f nixos/release.nix tests.firewall
```
