From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: change merge strategy for `str`, `int`, `float`, `path` and `enum`
Date: Fri, 26 Jul 2019 13:46:38 +0000
Message-ID: <65380.r267196180@nixpkgs.nixlore.dev>
In-Reply-To: <65380@nixpkgs.nixlore.dev>
References: <65380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65380#pullrequestreview-267196180
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While looking through the git logs, I couldn't find any technical reason for this. However, `mergeOneOption` has existed longer than `mergeEqualOption`, which was introduced only in e212e07cf6aac9d9e1c46db34b17fd16be2399c3. So it's probably just that @edolstra didn't think of using it for more types than `bool`.

Also pinging @Profpatsch, but this looks good to me

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
