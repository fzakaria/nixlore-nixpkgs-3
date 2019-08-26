From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Mon, 26 Aug 2019 18:14:31 +0000
Message-ID: <67510.c524968422@nixpkgs.nixlore.dev>
In-Reply-To: <67510@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#issuecomment-524968422
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a minor `mint` change for removing all `buildInputs` except `openssl`, because the others didn't end up being needed

I also added a commit for adding a Crystal section to the nixpkgs docs
