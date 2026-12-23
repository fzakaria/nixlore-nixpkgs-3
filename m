From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: set MANPATH for "help" command
Date: Wed, 23 Dec 2026 09:56:03 +0000
Message-ID: <606182.r6476964244@nixpkgs.nixlore.dev>
In-Reply-To: <606182@nixpkgs.nixlore.dev>
References: <606182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606182#pullrequestreview-6476964244
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution.

I tried to reproduce the issue locally, but I couldn't.

I ran:
```bash
nix-build -A fdupes https://github.com/NixOS/nixpkgs/archive/63b5daad2e11573be2ca0ccd46ddd5f9d37833b7.tar.gz
```
`63b5daad2e11573be2ca0ccd46ddd5f9d37833b7` is the current tip of the `master` branch.

Then when I run:
```bash
./result/bin/fdupes --help
```
https://github.com/user-attachments/assets/948ae6af-f5cc-438f-ac8b-9939990cca42

I get the help text printed directly to the terminal.

Can you please provide minimal reproduction instructions for the issue?
Or maybe provide a minimal system config that I can test in a QEMU VM?
