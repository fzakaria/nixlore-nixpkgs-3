From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add normal theme support for slim and slimlock
Date: Wed, 05 Feb 2014 13:43:15 +0000
Message-ID: <1682.c34168569@nixpkgs.nixlore.dev>
In-Reply-To: <1682@nixpkgs.nixlore.dev>
References: <1682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1682#issuecomment-34168569
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about simply using /etc/slimlock.conf? Then we don't need to patch slim or rebuild slim when the theme changes. All that's needed for this is to set SYSCONFDIR to /etc during the build.
