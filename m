From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine not executing most binaries
Date: Fri, 25 Aug 2017 09:22:27 +0000
Message-ID: <28504.c324867620@nixpkgs.nixlore.dev>
In-Reply-To: <28504@nixpkgs.nixlore.dev>
References: <28504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28504#issuecomment-324867620
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Aug 25, 2017 at 12:03:50AM +0000, Adam Russell wrote:
> I've just installed wineStaging, which I'm pretty sure is 32 bit only, and it also suffers this same problem.
> 

No, wineStaging is a version (unstable+patchset).
And can be built for both 64- and 32-bit.

I am open to suggestion, how to test 64-bit/combined builds as well.
(on which application)
