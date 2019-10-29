From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 11:56:51 +0000
Message-ID: <71684.rc340031960@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc340017226@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc340017226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340031960
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -0,0 +1,266 @@
> +{ system

In different cases there would be different outcomes:

- keep two test drivers: reduce this duplication
- keep only python driver: remove this file, make the other work with python.

Community discussion results point towards the latter, so i will remove once it's all ported.
