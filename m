From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-8.4.1 derivation is broken
Date: Wed, 24 Jan 2018 15:25:05 +0000
Message-ID: <34229.c360169888@nixpkgs.nixlore.dev>
In-Reply-To: <34229@nixpkgs.nixlore.dev>
References: <34229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34229#issuecomment-360169888
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by #34232-- our git fetcher is currently broken re:submodules.

Please give that a try (or wait until it is merged) and update us with your findings.
