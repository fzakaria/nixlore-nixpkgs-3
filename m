From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] some overrideDerivation cleanups
Date: Fri, 15 Jun 2018 13:23:48 +0000
Message-ID: <41732.c397618622@nixpkgs.nixlore.dev>
In-Reply-To: <41732@nixpkgs.nixlore.dev>
References: <41732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41732#issuecomment-397618622
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`{ meta ? meta }: ` is pretty nonsensical indeed, but having e.g. `{ stdenv, enableFoo ? stdenv.isLinux }:` is pretty useful.
