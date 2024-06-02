From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Sun, 02 Jun 2024 13:45:17 +0000
Message-ID: <49862.c2143859968@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-2143859968
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so I rebased this, switched the base to `staging` here, while also splitting off the noop part based on `master` into a separate PR https://github.com/NixOS/nixpkgs/pull/316668.

Since the first two commits are a noop, the last commit here now neatly shows the actual state `fetch*` names in Nixpkgs.

So, in short, the reality is that those names are a mess ATM.
