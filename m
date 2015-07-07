From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] linux/stdenv: Fixups to accomodate boostrap-tools changes and ssl in fetchurl
Date: Tue, 07 Jul 2015 18:00:24 +0000
Message-ID: <8082.c119284564@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082#issuecomment-119284564
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, as @domenkozar said, it's better to use `nix-prefetch-url` for that.
