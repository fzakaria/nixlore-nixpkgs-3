From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitit is broken again on 18.09
Date: Sun, 09 Sep 2018 18:31:45 +0000
Message-ID: <46421.c419735307@nixpkgs.nixlore.dev>
In-Reply-To: <46421@nixpkgs.nixlore.dev>
References: <46421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46421#issuecomment-419735307
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed earlier in #nixos, gitit from upstream master has support for pandoc 2, and hoauth2 does build when jailbroken, so that's probably the overrides we should be using.
