From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] linux/make-bootstrap-tools: Add support for a real XZ and HTTPS in curl
Date: Sun, 31 May 2015 07:46:21 +0000
Message-ID: <8081.c107141475@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081#issuecomment-107141475
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed but we have to change all of those sources first. I think it's worth
just leaving it in.

On Sun, May 31, 2015, 00:45 Vladimír Čunát notifications@github.com wrote:

> In general, I believe we should replace (most) usages of bz2 by xz. It's
> supposed to be significantly superior in _both_ compression ratio and
> resources needed for decompression. We might even drop bzip2 from the
> bootstrap tarball, but there would be little gain (~150 kB).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8081#issuecomment-107141444.
