From: "luccabb" <luccabb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cuda-8.0 derivation does not build
Date: Thu, 08 Jun 2023 03:30:25 +0000
Message-ID: <27913.c1581836213@nixpkgs.nixlore.dev>
In-Reply-To: <27913@nixpkgs.nixlore.dev>
References: <27913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27913#issuecomment-1581836213
X-GitHub-Login: luccabb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered this issue with cuda `.run` files in a context unrelated to nix.

[Running as](https://discourse.nixos.org/t/dev-tty-not-available-in-checkphase-when-writing-my-first-derivation/10492/11):
```bash
script -c "<your_command>"
```
gave a more informative description:
```log
Script started, file is typescript
Extraction failed.
Ensure there is enough space in /tmp and that the installation package is not corrupt
```
