From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `dhall-text` fails build
Date: Thu, 12 Jul 2018 16:18:31 +0000
Message-ID: <43375.c404568516@nixpkgs.nixlore.dev>
In-Reply-To: <43375@nixpkgs.nixlore.dev>
References: <43375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43375#issuecomment-404568516
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream fixed this: https://github.com/dhall-lang/dhall-text/pull/9

And subsequently made a new release.  Not sure the protocol for updating haskell packages but seems like we just need to bump the version we're using?
