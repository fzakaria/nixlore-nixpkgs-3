From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distributed-process-platform: add package
Date: Sat, 08 Nov 2014 01:22:39 +0000
Message-ID: <4881.c62239144@nixpkgs.nixlore.dev>
In-Reply-To: <4881@nixpkgs.nixlore.dev>
References: <4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4881#issuecomment-62239144
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated package to use Hackage's version and added `hyperlinkSource = false;`. Also, `--no-hyperlink-source` cabal2nix's flag seems to be broken (should I report an issue?) -- I've added this flag manually. Going to sleep now.
