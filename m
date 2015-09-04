From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: add a patch to address a problem with Julia
Date: Fri, 04 Sep 2015 00:46:05 +0000
Message-ID: <9634.c137612385@nixpkgs.nixlore.dev>
In-Reply-To: <9634@nixpkgs.nixlore.dev>
References: <9634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9634#issuecomment-137612385
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the regular staging branch if it really affects that many targets and
then we can eventually Cherry pick to the release. Post-15.06 was
intentended for dramatic changes not to be tied up in this release.

On Thu, Sep 3, 2015, 17:40 Nikolay Amiantov notifications@github.com
wrote:

> Do we want this in release-15.09? If yes, to what branch should I commit
> this first? If not, would staging-post-15.06 be good enough?
> 
> cc @ttuegel https://github.com/ttuegel @7c6f434c
> https://github.com/7c6f434c (Julia maintainers), @vcunat
> https://github.com/vcunat (last person who touched libunwind)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9634#issuecomment-137611757.
