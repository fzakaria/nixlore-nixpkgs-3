From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dosfstools: upgrade is causing tests failures
Date: Wed, 11 May 2016 23:43:58 +0000
Message-ID: <15394.c218622183@nixpkgs.nixlore.dev>
In-Reply-To: <15394@nixpkgs.nixlore.dev>
References: <15394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15394#issuecomment-218622183
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also align the fs size correctly so that you don't need to skip
this check.

On Wed, May 11, 2016 at 4:41 PM obadz notifications@github.com wrote:

> see http://hydra.nixos.org/build/35505675/nixlog/1
> 
> cc @nckx https://github.com/nckx
> 
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/15394#issuecomment-218619003
