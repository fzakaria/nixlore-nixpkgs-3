From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip is missing photosmart printers
Date: Mon, 31 Jul 2017 13:09:52 +0000
Message-ID: <27740.c319062260@nixpkgs.nixlore.dev>
In-Reply-To: <27740@nixpkgs.nixlore.dev>
References: <27740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27740#issuecomment-319062260
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... sort of. There's documentation for NixOS configuration options: https://nixos.org/nixos/options.html#printing

If it were documented outright it would be in the [NixOS](https://nixos.org/nixos/manual/) manual since CUPS is a service, so it's at the OS level.

Roughly speaking, the Nix manual covers the Nix language and the tooling, such as `nix-build`. The Nixpkgs manual covers the packages, including abstractions reused by throughout the packages, such as functions for fetching sources from Github, and tools like `cabal2nix`. The NixOS manual covers installation, configuration, and maintenance of the OS, so things like the kernel and services. It takes a little while to figure out what is what :)
