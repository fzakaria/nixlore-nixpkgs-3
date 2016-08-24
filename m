From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Merge branch 'modprobe-fix' of git://github.com/abbradar/nixpkgs""
Date: Wed, 24 Aug 2016 11:53:17 +0000
Message-ID: <17957.c242037330@nixpkgs.nixlore.dev>
In-Reply-To: <17957@nixpkgs.nixlore.dev>
References: <17957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17957#issuecomment-242037330
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, the proper way would have been 1. revert bad merge into master 2. immediately merge master into staging 3. immediately revert revert in staging.
