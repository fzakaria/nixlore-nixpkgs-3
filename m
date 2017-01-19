From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slim changes session type to "xterm" after an failed login attempt
Date: Thu, 19 Jan 2017 17:23:42 +0000
Message-ID: <21958.c273840384@nixpkgs.nixlore.dev>
In-Reply-To: <21958@nixpkgs.nixlore.dev>
References: <21958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21958#issuecomment-273840384
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was bitten by this too.

But the real solution **should be** not to use SLiM as default DM, according to NixOS deprecation policies. [SLiM is discontinued](https://www.reddit.com/r/linux/comments/2hc72g/anyone_know_what_happened_to_the_slim_display/)

I remember there already was a discussion about switching default DM, but I don't remember what was proposed instead. 

Maybe SDDM?
