From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 15 Feb 2019 10:29:48 +0000
Message-ID: <55812.c463988888@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#issuecomment-463988888
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW if there were a modified version like `python.withPackagesArgs` that accepts parameters, it would also be convenient to pass the `permitUserSite` arg from the previous PR that way :). Since `python.withPackages` is just a shallow wrapper around the builder it seems convenient to expose more of the builder's args through it.

Anyway, thanks for the review so far! I'll look into your suggestions tomorrow.
