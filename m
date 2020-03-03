From: "jtrakk" <jtrakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inclusion of tests in Python package installations is causing collisions
Date: Tue, 03 Mar 2020 01:58:10 +0000
Message-ID: <81482.c593726101@nixpkgs.nixlore.dev>
In-Reply-To: <81482@nixpkgs.nixlore.dev>
References: <81482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81482#issuecomment-593726101
X-GitHub-Login: jtrakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poetry provides a static declarative syntax, virtualenv management, a dependency-version resolver, lockfiles, and publication to PyPI, none of which are offered by setuptools. [poetry2nix](https://github.com/nix-community/poetry2nix/) is a new tool for helping Nix use Poetry-based projects by pulling the hashes from the lockfiles.
