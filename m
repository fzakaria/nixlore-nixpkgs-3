From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfs regressions on stable kernels
Date: Mon, 09 Feb 2015 19:43:03 +0000
Message-ID: <6231.c73575646@nixpkgs.nixlore.dev>
In-Reply-To: <6231@nixpkgs.nixlore.dev>
References: <6231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6231#issuecomment-73575646
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is now on it:

<pre>Am 09.02.2015 um 20:34 schrieb Kees Cook:
> Hi!
>
> Yeah, this does sound like a regression due to the crypto alias rework.
> I'm looking through the code now trying to see how crc32c is loaded.
> Other filesystems do things like this:
> crypto_alloc_shash("crc32c", ...
> but I can't find this in xfs. I'll keep digging...
>
> -Kees</pre>
