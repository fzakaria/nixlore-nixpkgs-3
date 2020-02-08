From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsCache: Fix cross-compilation, use nativeBuildInputs
Date: Sat, 08 Feb 2020 14:28:09 +0000
Message-ID: <73344.c583741293@nixpkgs.nixlore.dev>
In-Reply-To: <73344@nixpkgs.nixlore.dev>
References: <73344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73344#issuecomment-583741293
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hoooh, `cache32` is some scary `x86_64` only assumption, but it shouldn't be what breaks aarch64. cc @samueldr on that.
