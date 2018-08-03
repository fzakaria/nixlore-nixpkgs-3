From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] *diag: use python3 and toPythonApplication
Date: Fri, 03 Aug 2018 15:35:05 +0000
Message-ID: <44408.c410291300@nixpkgs.nixlore.dev>
In-Reply-To: <44408@nixpkgs.nixlore.dev>
References: <44408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44408#issuecomment-410291300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's listed in this package's `install_requires`: https://github.com/thewtex/sphinx-contrib/blob/master/actdiag/setup.py#L31
I'll use `toPythonApplication` then.
