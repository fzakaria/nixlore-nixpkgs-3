From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] djangorestframework-jwt: init at 1.11.0
Date: Fri, 18 Jan 2019 13:16:32 +0000
Message-ID: <53698.c455542477@nixpkgs.nixlore.dev>
In-Reply-To: <53698@nixpkgs.nixlore.dev>
References: <53698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53698#issuecomment-455542477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda I accidentally added the django-rest-auth module. Can I submit more than 1 module at once?

If it makes sense to, e.g. if these are all required for a certain package you're packaging, you *should* put these commits in a single PR.
