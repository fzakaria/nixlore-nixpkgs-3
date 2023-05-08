From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 08 May 2023 12:25:25 +0000
Message-ID: <9415.c1538275610@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-1538275610
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a first step, it would be great if a warning were added to the `nix` manual (right at the beginning when installing it as a stand-alone program) and to the installation script:

> !!! programs with graphical acceleration will not work. See [issue 9415](https://github.com/NixOS/nixpkgs/issues/9415) !!!
> !!! We recommend the use of [nixGL](https://github.com/guibou/nixGL) !!!

Even if absolutely nothing is done to resolve the issue, at least users will be aware of the issue and a possible workaround.

If someone can point me to the nix manual source, I can create a PR with the warning.
