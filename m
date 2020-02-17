From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vispy: init at 0.6.4
Date: Mon, 17 Feb 2020 03:04:25 +0000
Message-ID: <79235.r359467369@nixpkgs.nixlore.dev>
In-Reply-To: <79235@nixpkgs.nixlore.dev>
References: <79235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79235#pullrequestreview-359467369
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly LGTM.

Can you add yourself as a maintainer of the packages?
Also, can you try to add unit tests (if possible). Don't need 100% of the test suite, they just help when bumping dependencies and ensure something doesn't break.
