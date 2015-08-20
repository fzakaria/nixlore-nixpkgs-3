From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Thu, 20 Aug 2015 18:10:31 +0000
Message-ID: <9368.c133104152@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133104152
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should provide a pretty significant performance boost for applications
allocating lots of memory. This was extremely noticeable on windows and has
made a noticeable improvement in Firefox for me since it has been enabled.

On Thu, Aug 20, 2015, 11:04 Eelco Dolstra notifications@github.com wrote:

> @wkennington https://github.com/wkennington Why use jemalloc when it's
> not the default on Linux?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133100195.
