From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-modules/decorator doesn't build
Date: Tue, 18 Feb 2020 01:23:49 +0000
Message-ID: <75554.c587230248@nixpkgs.nixlore.dev>
In-Reply-To: <75554@nixpkgs.nixlore.dev>
References: <75554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75554#issuecomment-587230248
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in upstream with https://github.com/micheles/decorator/pull/79

Relevant for #80379 

Once above PR is in a new release (which I hope should be soon) we can update the package in master and 20.03 to fix this
