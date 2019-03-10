From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sun, 10 Mar 2019 10:11:18 +0000
Message-ID: <57123.c471274262@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-471274262
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij,

> 1d1ebf5a58a1ad1d87a8fa067ee0c56f8b9a87e1 changes the semantics of `haskellPackageOverrides` a bit as `config.haskellPackageOverrides` is never undefined now. @peti, should I change that? If so then how? The interaction between `config.haskellPackageOverrides` and `haskell.packageOverrides` seems nontrivial.

I removed `haskellPackageOverrides` entirely in ee1f34e9f1d89735d3ed78f8429d8435b807a247. Does that help?
