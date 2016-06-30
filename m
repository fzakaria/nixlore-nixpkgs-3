From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 30 Jun 2016 05:27:36 +0000
Message-ID: <16017.c229562723@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-229562723
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra is there a way to use nix parser as a library? I can generate nix instead of json using text templates in Go but I can't automate package reuse in go2nix without parsing nix.
I remember that there was an initiative by @zimbatm  to make a subset of nix with only literal values, but it looks like it's ended as JSON anyway https://github.com/ryantrinkle/nixpkgs/blob/be30ba8e0eabbc2483122ddf9d5911484df3a578/pkgs/build-support/fetchgit/nix-prefetch-git#L326 ?
