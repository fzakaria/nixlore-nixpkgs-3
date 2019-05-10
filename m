From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 10 May 2019 22:04:34 +0000
Message-ID: <60788.c491443263@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-491443263
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kampka Is there any reason using a symlink for your first point wouldn't work?

The idiomatic behaviour you mention in nixos modules comes with many problems itself. See https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267738399 for a brief discussion on why adding a `dataDir` is inconvenient.

cc @flokli and @Infinisil as possibly interested parties
