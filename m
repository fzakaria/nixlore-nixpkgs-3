From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove `pythonPackages.flask_cache`
Date: Tue, 17 Jul 2018 22:59:38 +0000
Message-ID: <43693.c405754929@nixpkgs.nixlore.dev>
In-Reply-To: <43693@nixpkgs.nixlore.dev>
References: <43693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43693#issuecomment-405754929
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for your feedback @dotlambda!

I fixed the `pname/version` vs `name` issue and applied the patch you've linked to `1.3.1` of `graphite_api` using `git apply -3` (it didn't apply from scratch, so I couldn't use `fetchpatch`).

Is there anything else to fix? :)
