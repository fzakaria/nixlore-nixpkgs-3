From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Store one package per line in nix-support/propagated-*
Date: Mon, 10 Jul 2017 16:12:07 +0000
Message-ID: <27284.c314155167@nixpkgs.nixlore.dev>
In-Reply-To: <27284@nixpkgs.nixlore.dev>
References: <27284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27284#issuecomment-314155167
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spaces in store paths can never possibly work since you can't escape a space in a `#!` line (and probably one zillion similar places).
