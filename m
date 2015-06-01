From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add patch for haskell-iconv to support GHC 7.10.
Date: Mon, 01 Jun 2015 15:29:27 +0000
Message-ID: <8084.c107584439@nixpkgs.nixlore.dev>
In-Reply-To: <8084@nixpkgs.nixlore.dev>
References: <8084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8084#issuecomment-107584439
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I notice that a new version of iconv, 0.4.1.3, was released today! This version adds support for GHC 7.10. So the patch of this PR is no longer necessary.

If you want, you can simply revert the changes of this PR, otherwise I can create a new PR to remove the patch file and the lines added to `configuration-ghc-7.10.x.nix`?
