From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.go
Date: Wed, 07 Sep 2022 15:45:09 +0000
Message-ID: <77591.c1239569906@nixpkgs.nixlore.dev>
In-Reply-To: <77591@nixpkgs.nixlore.dev>
References: <77591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77591#issuecomment-1239569906
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a [proposal](https://github.com/golang/go/issues/26492) for Go to include a simple `-static` build flag to statically compile an executable.

This proposal also has a [comment](https://github.com/golang/go/issues/26492#issuecomment-435462350) suggesting that currently flags and tags to build a completely statically linked executables differ depending on the OS.
