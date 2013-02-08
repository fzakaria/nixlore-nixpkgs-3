From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per package CPU optimized CFLAGS
Date: Fri, 08 Feb 2013 15:59:29 +0000
Message-ID: <305.c13296753@nixpkgs.nixlore.dev>
In-Reply-To: <305@nixpkgs.nixlore.dev>
References: <305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305#issuecomment-13296753
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Feb 08, 2013 at 07:48:02AM -0800, Danny Wilson wrote:

> @aszlig if you take the graphs you can see alot of packages take 5-10% less time compared to ubuntu.  The written conclusion seems to ignore that. Gzip is even more dramatic, and webservers gzip all day.

For what I see, the i686 gzip is close to the newer platforms (P3/Core2). It
only wins over i486. NixOS/Nixpkgs should be for i686, and if it is not, then we
should fix it.
