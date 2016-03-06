From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: improvements
Date: Sun, 06 Mar 2016 04:00:11 +0000
Message-ID: <10219.c192800654@nixpkgs.nixlore.dev>
In-Reply-To: <10219@nixpkgs.nixlore.dev>
References: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219#issuecomment-192800654
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of latest `master` branch.

Now that kde applications for kde4 are no longer available, libkface and libkgeomap dependencies
could no longer be retrieved. Made those two optional via flags. When requested and
dependencies null, provide proper flags to cmake so that they are built by the digikam package.

Built and used. Everything still work fine.
