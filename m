From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: fix darwin build by specifying dependency on tornado 4
Date: Tue, 19 Mar 2019 21:47:24 +0000
Message-ID: <46687.c474597588@nixpkgs.nixlore.dev>
In-Reply-To: <46687@nixpkgs.nixlore.dev>
References: <46687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46687#issuecomment-474597588
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please move Tornado 4.5 into the salt expression.

Why hasn't this been done yet? It's now used by many more applications which all should use `packageOverrides` instead!
