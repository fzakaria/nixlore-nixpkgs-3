From: "nartamonov" <nartamonov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Thu, 19 Jan 2023 17:28:57 +0000
Message-ID: <38635.c1397349010@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-1397349010
X-GitHub-Login: nartamonov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am just getting started with nix and following the Nix manual. On [chapter 9](https://nixos.org/nix/manual/#ch-basic-package-mgmt), one of the suggested lines to execute is this `nix-env -qa`, so when I run it I get the same error:

Got the same behaviour, tried `nix-env -qaP firefox` from the [chapter 4](https://nixos.org/manual/nix/stable/package-management/basic-package-mgmt.html) of Nix Manual and got out of memory. Virtual machine has 2GB of RAM.

I'm new to NixOS and learning it now. Honestly, the emergence of such problem with basic command after an hour of study is not what I expected. Otherwise, I very like the whole idea of NixOS but my confidence was shaken.
