From: "krisajenkins" <krisajenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add csv-conduit, packdeps
Date: Fri, 09 Jan 2015 09:24:58 +0000
Message-ID: <5402.c69311129@nixpkgs.nixlore.dev>
In-Reply-To: <5402@nixpkgs.nixlore.dev>
References: <5402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5402#issuecomment-69311129
X-GitHub-Login: krisajenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this incorrectly named in `pkgs/top-level/haskell-packages.nix`? I have a project that depends on `csv-conduit`, and according to `cabal2nix` the nix entry should be camel-cased - `csvConduit`.

(I can sumbit a PR if it's wanted. But I'm a nix n00b, so I thought I'd confirm first...)
