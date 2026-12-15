From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Tue, 15 Dec 2026 07:49:05 +0000
Message-ID: <560364.c7727670361@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#issuecomment-7727670361
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added `mcap` and `mcap_protobuf` python packages, which I use often. Ignoring the ROS1 and ROS2 encoders. Some of the tests for `mcap` use data in git-lfs, they are disabled in the package check and enabled in the `passthru.tests.full` package. `mcap_protobuf` has no such restrictions, so all the tests run.
> 
> Complements the existing `mcap-cli` package from FoxGlove.
> ## Things done
> 
>     * Built on platform:
>       
>       * [x]  x86_64-linux
>       * [x]  aarch64-linux
>       * [ ]  aarch64-darwin
> 
>     * Tested, as applicable:
>       
>       * [ ]  [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
>       * [x]  [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
>       * [x]  Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
> 
>     * [x]  Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
> 
>     * [ ]  Tested basic functionality of all binary files, usually in `./result/bin/`.
> 
>     * Nixpkgs Release Notes
>       
>       * [ ]  Package update: when the change is major or breaking.
> 
>     * NixOS Release Notes
>       
>       * [ ]  Module addition: when adding a new NixOS module.
>       * [ ]  Module update: when the change is significant.
> 
>     * [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
> 
>     * [x]  Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

1. Your commits do not follow the correct nomenclature. It should be `python3Packages.mcap: init at 0.6.0; mcap: init at 0.6.0`.
2. duplication of #520196. You are stealing my intellectual property, and that is simply outrageous.
