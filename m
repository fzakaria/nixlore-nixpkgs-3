From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Wed, 10 Jul 2019 13:23:08 +0000
Message-ID: <64552.c510059032@nixpkgs.nixlore.dev>
In-Reply-To: <64552@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#issuecomment-510059032
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Comments made in the other PR need to be addressed.

Oops! Must've resolved the wrong commit.  

To confirm: Do I need to rewrite _all_ openrazer expressions in `all-packages` and `python-packages` to be under `pkgs/development/python-modules/*`, or just those in `python-packages`?
