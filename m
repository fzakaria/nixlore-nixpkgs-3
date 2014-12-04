From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Thu, 04 Dec 2014 12:55:13 +0000
Message-ID: <5194.c65627612@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65627612
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot that I fixed the libcurl bug in staging. I'll rebase this
branch onto the fixed one ASAP.
On Dec 4, 2014 6:32 AM, "Georges Dubus" notifications@github.com wrote:

> @ttuegel https://github.com/ttuegel I tired with includeUserConf = false,
> but it doesn't seem to improve things. Here is a screenshot, so you can
> confirm if the rendering is indeed bad, or if it's just me not being used
> to it: http://i.imgur.com/MTsMDIW.png
> 
> Also, I get error: substituterdownload-from-binary-cache.pl' died
> unexpectedly` when I try to rebuild from you branch, so it'll take a little
> longer to try the options you mentioned.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65625316.
