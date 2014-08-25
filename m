From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Import word-trie, a library that implements a finite trie over words
Date: Mon, 25 Aug 2014 02:36:24 +0000
Message-ID: <3777.c53221905@nixpkgs.nixlore.dev>
In-Reply-To: <3777@nixpkgs.nixlore.dev>
References: <3777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3777#issuecomment-53221905
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may or may not end up actually using this library, depending on whether `bytestring-trie` gives better performance even in light of constant conversions. I would hold off with merging this especially considering I'm probably the one that's going to make the Yi release.
