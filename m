From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codimd: js-sequence-diagrams: use git source rather than the NPM tarball
Date: Fri, 12 Apr 2019 10:23:35 +0000
Message-ID: <59194.c482523239@nixpkgs.nixlore.dev>
In-Reply-To: <59194@nixpkgs.nixlore.dev>
References: <59194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59194#issuecomment-482523239
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had a short chat with @WilliButz. We both agreed that this is the best solution for now and unless I hear otherwise, I'd merge/backport the fix tonight.

I know that this isn't the best solution, but it should be fine for now. As mentioned in [original issue](https://github.com/NixOS/nixpkgs/pull/58976#issuecomment-480011393), it's planned to switch to `yarn2nix` in the long term as it will significantly reduce the complexity of the current packaging situation for `codimd`.
