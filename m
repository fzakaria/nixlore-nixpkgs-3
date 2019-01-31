From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of NixPkgs manual is broken
Date: Thu, 31 Jan 2019 21:17:22 +0000
Message-ID: <55014.c459509660@nixpkgs.nixlore.dev>
In-Reply-To: <55014@nixpkgs.nixlore.dev>
References: <55014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55014#issuecomment-459509660
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even on f89f2478 the job builds and most likely will build for you as well
```
$ git checkout f89f2478
$ nix build -f nixos/release-combined.nix nixpkgs.manual
```
but I confirm that `make` in `nix-shell` indeed is broken.
