From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack --nix" can't link postgresql-simple in recent versions of Nixpkgs
Date: Sun, 07 Aug 2016 08:44:48 +0000
Message-ID: <17575.c238070996@nixpkgs.nixlore.dev>
In-Reply-To: <17575@nixpkgs.nixlore.dev>
References: <17575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17575#issuecomment-238070996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bisect confuses me, but our `openssl` does _not_ ship with static libraries. I can't see any changes around that during the last several months, and those missing symbols certainly belong to openssl.

/cc @peti who understands haskell packaging much better.
