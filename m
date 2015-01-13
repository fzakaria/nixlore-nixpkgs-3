From: "nkaretnikov" <nkaretnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New Haskell package: yesod-markdown
Date: Tue, 13 Jan 2015 22:19:38 +0000
Message-ID: <5679.c69832118@nixpkgs.nixlore.dev>
In-Reply-To: <5679@nixpkgs.nixlore.dev>
References: <5679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5679#issuecomment-69832118
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm FWIW, cabal init allows to select GPL-2 and GPL-3.

@peti I pushed the patch upstream, the maintainer bumped the version and uploaded it to Hackage, I force-pushed again. Now cabal2nix parses the license field correctly.
