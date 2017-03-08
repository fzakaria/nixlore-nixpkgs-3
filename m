From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Wed, 08 Mar 2017 15:20:47 +0000
Message-ID: <14874.c285069875@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-285069875
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These one-issue-fits-all always end up the same way: no positive outcome.

Please, open a new issue if you think something can be fixed and please remember to describe exactly what's going on in your case. Pasting just that S3 retrieval failed is not enough, it could happen due to a few dozen reasons.

@butterflya pointing fingers and passive aggressive blaming won't help. It never did. Please calm down and unless you can:

1) suggest **exactly and how** the current situation can be fixed
2) pay someone to implement a fix

join the club and wait until we pin down these issues.

Half of this thread is already resolved:

1) S3 was down
2) @despairblue had DNS issues
3) @obadz  Nix commit fixed it for him

So we're working on it.
