From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Sun, 29 Nov 2026 23:46:31 +0000
Message-ID: <555734.r6105443966@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#pullrequestreview-6105443966
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129234631._Ww6qXjkgiAFAWCHoCaEelQ_rp9WOdiFWtJwl4owCkM@z>

Changes requested.

I think you can safely remove the entire `derivationArgs` since all it's doing is setting `strictDeps` here.
