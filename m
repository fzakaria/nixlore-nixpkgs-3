From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Tue, 18 Aug 2015 21:04:16 +0000
Message-ID: <8494.c132350164@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-132350164
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll need to rebase and at least comment out the code for checking
dependencies. I think it's worth keeping around until we have a nix
feature, just not enabled in the default build. Anyone updating the package
should build with it enabled though.

On Tue, Aug 18, 2015, 13:11 Pascal Wittmann notifications@github.com
wrote:

> Any updates on this?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-132335597.
