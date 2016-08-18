From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update gnupg and libgcrypt on release-16.03 (fixes CVE-2016-6313)
Date: Thu, 18 Aug 2016 10:38:47 +0000
Message-ID: <17816.c240687261@nixpkgs.nixlore.dev>
In-Reply-To: <17816@nixpkgs.nixlore.dev>
References: <17816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17816#issuecomment-240687261
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `cherry-pick -x` is typically desired, in order to keep the reference to the commit on master.
