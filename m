From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: introduced ShellCheck.
Date: Thu, 18 Sep 2014 06:03:47 +0000
Message-ID: <4126.c55998397@nixpkgs.nixlore.dev>
In-Reply-To: <4126@nixpkgs.nixlore.dev>
References: <4126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4126#issuecomment-55998397
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out. The license defined in original cabal file is "OtherLicense" but the LICENSE file is an AGPL 3 license which is supported by cabal. Maybe I should first inform the author.

Btw, I'm also going to send a cabal2nix PR to handle AGPL stuff.
