From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document build-support package for substituteAll and substitute
Date: Fri, 17 Nov 2023 21:52:16 +0000
Message-ID: <65252.c1817154868@nixpkgs.nixlore.dev>
In-Reply-To: <65252@nixpkgs.nixlore.dev>
References: <65252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65252#issuecomment-1817154868
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to try to help with this, but it will be my first documentation contribution.

For my future convenience:
- `substituteAll` function: <https://github.com/NixOS/nixpkgs/blob/4d968c70fb320edbe0a94d6a6a834d9ed2de351f/pkgs/stdenv/generic/setup.sh#L938>
- `substituteAll` documentation: <https://github.com/NixOS/nixpkgs/blob/4d968c70fb320edbe0a94d6a6a834d9ed2de351f/doc/stdenv/stdenv.chapter.md#substituteall-infile-outfile-fun-substituteall>
- `substitute` packages: <https://github.com/NixOS/nixpkgs/tree/4d968c70fb320edbe0a94d6a6a834d9ed2de351f/pkgs/build-support/substitute>

Reading through [the nixpkgs contributing buide](https://github.com/NixOS/nixpkgs/blob/de20681ff7cb84daea4d85630a6a59f2eacf265e/CONTRIBUTING.md?plain=1) and [the manual's section on contributing to documentation](https://nixos.org/manual/nixpkgs/stable/#chap-contributing), I'm guessing this would go into something like... `nixpkgs/doc/packages/stdenv.section.md`? Or maybe `nixpkgs/doc/packages/substitute.section.md`?
