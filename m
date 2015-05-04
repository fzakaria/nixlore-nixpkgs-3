From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 16:35:12 +0000
Message-ID: <7681.c98774106@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98774106
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, bash is slow, especially since I can't nicely cache header lookups
or anything terribly fancy. However, it wasn't that slow when I rebuilt the
stdenv and some core packages. My guess is that it would only be noticeably
bad for gcc and boost. Worst case we could write a binary for this one but
I dont think this routine is slow enough to justify that yet.

On Mon, May 4, 2015, 2:13 AM Eelco Dolstra notifications@github.com wrote:

> Though of course Perl is not part of stdenv...
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98644248.
