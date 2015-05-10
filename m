From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Sun, 10 May 2015 18:13:56 +0000
Message-ID: <7792.c100676263@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-100676263
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> package blaze-html-0.7.1.0 is broken due to missing package 
> text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91 

These packages have become inconsistent on your machine. (Cc: @Fuuzetsu might be interested.) The only way to recover from this issue is to garbage collect all GHC 7.10.x related packages and to re-build / download  everything from scratch.
