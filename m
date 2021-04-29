From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell generic bash completions break cross-compilation
Date: Thu, 29 Apr 2021 14:54:47 +0000
Message-ID: <49748.c829306709@nixpkgs.nixlore.dev>
In-Reply-To: <49748@nixpkgs.nixlore.dev>
References: <49748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49748#issuecomment-829306709
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The protocol between shell and executable has been fairly stable and the maintainer cares about compatibility, because non-Nix users can have scripts that are out of sync with (upgraded) executables.
Additionally, the protocol may be upgraded to a more forward-compatible form similar to, say, http response headers. See https://github.com/pcapriotti/optparse-applicative/pull/414
