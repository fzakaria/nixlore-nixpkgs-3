From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] linux/stdenv: Fixups to accomodate boostrap-tools changes and ssl in fetchurl
Date: Tue, 07 Jul 2015 18:04:15 +0000
Message-ID: <8082.c119286190@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082#issuecomment-119286190
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but it isn't always obvious what that URL is if you aren't directly
calling it (fetchFromGitHub and family) or the calls in Ruby gems. On top
of that it is too easy for other developers to follow the same practice. I
don't think the right answer is to not include this because users shouldn't
do it.

On Tue, Jul 7, 2015, 11:00 Eelco Dolstra notifications@github.com wrote:

> Yeah, as @domenkozar https://github.com/domenkozar said, it's better to
> use nix-prefetch-url for that.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8082#issuecomment-119284564.
