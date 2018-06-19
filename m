From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: Limit usage of --extra-framework-dirs on Darwin for compat
Date: Tue, 19 Jun 2018 15:32:57 +0000
Message-ID: <41084.c398442766@nixpkgs.nixlore.dev>
In-Reply-To: <41084@nixpkgs.nixlore.dev>
References: <41084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41084#issuecomment-398442766
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait what 😮. This condition makes completely no sense to me, can you, please, elaborate? 😕

This appears to be a macOS-only thing, so why is it `!buildPlatform.isDarwin`? Why does the version of ghc matter? I guess, my question can be summed up as “Why not simply `buildPlatform.isDarwin`?”
