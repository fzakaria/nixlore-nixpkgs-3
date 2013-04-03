From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Udisks2 xfce
Date: Wed, 03 Apr 2013 15:23:18 +0000
Message-ID: <441.c15843095@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441#issuecomment-15843095
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only package which depends on udisks2 is gvfs. One may say that this
patchset just improves gvfs by adding one more backend into the set. Gvfs
is available to users by means of $GIO_EXTRA_MODULES which is set in
profile.sh, as before.

2013/4/3 Vladimír Čunát notifications@github.com

> I don't have a clue which packages (can) use udisks(2). git grep shows
> nothing, but maybe through dbus some can find it -- it's a bit impure but I
> don't see how to better handle such cases.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/441#issuecomment-15842144
> .
