From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sun, 21 Oct 2018 19:42:22 +0000
Message-ID: <48319.c431697816@nixpkgs.nixlore.dev>
In-Reply-To: <48319@nixpkgs.nixlore.dev>
References: <48319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48319#issuecomment-431697816
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wilkis3 yes, see my comment above, referring to https://github.com/nextcloud/server/pull/11404 .

I did not yet wrap my head around phpunit, and fixing the testcases in that PR (which prevents it from being merged).

As soon as I sorted that out, we'll be able to upstream the patch, so the integrity check shouldn't complain anymore in upcoming releases - but for now, that "onofficial" patch is required to get sendmail to work, `/usr/sbin/sendmail` doesn't exist on NixOS ;-)
