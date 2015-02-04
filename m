From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix i3 and rxvt-unicode on OS X.
Date: Wed, 04 Feb 2015 23:54:58 +0000
Message-ID: <6135.c72966570@nixpkgs.nixlore.dev>
In-Reply-To: <6135@nixpkgs.nixlore.dev>
References: <6135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6135#issuecomment-72966570
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cresh are you actually able to build `rxvt_unicode` on darwin? I'm getting a build failure (well, test-suite specifically) at `gdk-pixbuf`.
