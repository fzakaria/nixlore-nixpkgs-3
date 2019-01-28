From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] module system: small eval optimization
Date: Mon, 28 Jan 2019 14:02:50 +0000
Message-ID: <54637.r197050361@nixpkgs.nixlore.dev>
In-Reply-To: <54637@nixpkgs.nixlore.dev>
References: <54637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54637#pullrequestreview-197050361
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd like to take @nbp, @Profpatsch or @rycee to take a look at this as well.

One thing that could be changed is to throw an error when people pass an `options` argument to `mkOption`, this then corresponds to `optionSet`'s behavior

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
