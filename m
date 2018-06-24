From: "ezyang" <ezyang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell builder: Use $abi/$libname as --libsubdir
Date: Sun, 24 Jun 2018 22:14:28 +0000
Message-ID: <42224.c399791588@nixpkgs.nixlore.dev>
In-Reply-To: <42224@nixpkgs.nixlore.dev>
References: <42224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42224#issuecomment-399791588
X-GitHub-Login: ezyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexbiehl Does the change work? :) Naively I'd expect this *could* cause more thrashing in Nix, because the default generated values for these are not very stable.
