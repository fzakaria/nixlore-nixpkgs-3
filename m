From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build 32-bit json-glib on machine with large XFS filesystem
Date: Sat, 15 Jan 2022 00:43:17 +0000
Message-ID: <68241.c1013562870@nixpkgs.nixlore.dev>
In-Reply-To: <68241@nixpkgs.nixlore.dev>
References: <68241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68241#issuecomment-1013562870
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently started running into this issue with a bunch of builds, e.h. systemd and gtk3 and @jtojnar's patch seems to fix it.

I'll open a PR with it in the next days, if nobody here has any problem with that or wants to do that themselves.
