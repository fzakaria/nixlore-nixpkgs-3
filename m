From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etc: remove obsolete directories
Date: Mon, 25 Jul 2016 12:21:45 +0000
Message-ID: <17042.c234938119@nixpkgs.nixlore.dev>
In-Reply-To: <17042@nixpkgs.nixlore.dev>
References: <17042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17042#issuecomment-234938119
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to be extra-careful about that, and `rmtree` is only called on the directories if all children are either empty directories or symlinks to the `/etc/static`. Anyway, a review is welcome.
