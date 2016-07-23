From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPU hang with Intel graphics card and Chromium
Date: Sat, 23 Jul 2016 10:38:50 +0000
Message-ID: <5272.c234711693@nixpkgs.nixlore.dev>
In-Reply-To: <5272@nixpkgs.nixlore.dev>
References: <5272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5272#issuecomment-234711693
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream bug was marked duplicate in favor of https://bugs.freedesktop.org/show_bug.cgi?id=62373

Really, there is nothing we can do about this. We could create a new label `needs-upstream-fix` and leave it open, or we can close it, trusting that the fix will make its way into NixOS through the regular channels.

I vote to close this.
