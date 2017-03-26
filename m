From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: init at 3.9
Date: Sun, 26 Mar 2017 00:04:42 +0000
Message-ID: <24330.c289248365@nixpkgs.nixlore.dev>
In-Reply-To: <24330@nixpkgs.nixlore.dev>
References: <24330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24330#issuecomment-289248365
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profpatsch <notifications@github.com> writes:

> This won’t work with non-nixos. It should be patched to either `/usr/bin/env sendmail` or to a package directly.

ah right. maybe I should just leave it unpatched and let the user
configure it themselves? My idea here was to have something working out
of the box for nixos users...
