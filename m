From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.3 -> 2.2.5
Date: Fri, 02 Aug 2019 10:39:29 +0000
Message-ID: <64302.r270107437@nixpkgs.nixlore.dev>
In-Reply-To: <64302@nixpkgs.nixlore.dev>
References: <64302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64302#pullrequestreview-270107437
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested locally. Regarding the `Gemfile` discussion: I agree that we should either add a `Gemfile` for vagrant and/or leave a comment on how to regenerate vagrant's `gemset.nix`.

However I'd prefer to have an up-to-date version of vagrant on master and release-19.03 now, so I'll merge this for now, feel free to improve the documentation for this package in a separate PR and ping me :)

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
