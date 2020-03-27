From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mypy update broke the python test infrastructure
Date: Fri, 27 Mar 2020 00:52:37 +0000
Message-ID: <83458.c604759690@nixpkgs.nixlore.dev>
In-Reply-To: <83458@nixpkgs.nixlore.dev>
References: <83458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83458#issuecomment-604759690
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may want to add a proper warning for each of the [three linters](https://github.com/NixOS/nixpkgs/blob/1854831909783ab4238115906d1d90474c862cb4/nixos/lib/testing-python.nix#L37-L41), in their respective files, to properly test the test infra with the PR, fixing new issues as they come.
