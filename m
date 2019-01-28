From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] module system: small eval optimization
Date: Mon, 28 Jan 2019 14:14:25 +0000
Message-ID: <54637.c458146978@nixpkgs.nixlore.dev>
In-Reply-To: <54637@nixpkgs.nixlore.dev>
References: <54637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54637#issuecomment-458146978
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`options` and `optionSet` were deprecated for 5 years at least (https://github.com/NixOS/nixpkgs/commit/70a2c545274cda238c5eda28b60cfa9dbc6f7ed6#diff-2d2cc23a01923ed9f342b937c087d5b1R23). I've mentioned in release doc that we finally remove `types.optionSet`. Maybe I should also mention that `options` argument to `mkOption` is removed as well.
