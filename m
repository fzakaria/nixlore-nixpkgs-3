From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git currently does not build on i686
Date: Sun, 02 Jun 2019 19:26:14 +0000
Message-ID: <62268.c498058423@nixpkgs.nixlore.dev>
In-Reply-To: <62268@nixpkgs.nixlore.dev>
References: <62268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62268#issuecomment-498058423
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, nevermind. I somehow got cache.nixos.org removed from the `trusted-public-keys` field in `nix.conf`. Adding it back and now it downloads a substitute like it should have.
