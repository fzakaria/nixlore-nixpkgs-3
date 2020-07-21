From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-compliance: init at v1.2.11
Date: Tue, 21 Jul 2020 19:42:41 +0000
Message-ID: <85322.c662068395@nixpkgs.nixlore.dev>
In-Reply-To: <85322@nixpkgs.nixlore.dev>
References: <85322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85322#issuecomment-662068395
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> overall, i would like some maintainers listed.
> 
> If tests aren't available through Pypi, then i would prefer to checkout the source.

@jonringer I've addressed all of your comments except for the tests for the pysingleton module. Unfortunately, the repository for this module was deleted. I did use `pythonImportsCheck` for it though.
