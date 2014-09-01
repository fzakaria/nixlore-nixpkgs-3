From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-wrapper: fix wrapped argv[0] without sed (maybe^_^)
Date: Mon, 01 Sep 2014 21:08:39 +0000
Message-ID: <3407.c54091792@nixpkgs.nixlore.dev>
In-Reply-To: <3407@nixpkgs.nixlore.dev>
References: <3407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3407#issuecomment-54091792
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, we will have to keep this even in FHS-compliant chroot environments, which is not nice.

Also, this is a mass-rebuild change
