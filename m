From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add csv-conduit, packdeps
Date: Fri, 09 Jan 2015 12:47:42 +0000
Message-ID: <5402.c69329998@nixpkgs.nixlore.dev>
In-Reply-To: <5402@nixpkgs.nixlore.dev>
References: <5402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5402#issuecomment-69329998
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, the attribute is supposed to be spelled csvConduit; otherwise other cabal2nix-generated builds won't find it..
