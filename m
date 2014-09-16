From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: Cleanup in case reload fails
Date: Tue, 16 Sep 2014 19:34:05 +0000
Message-ID: <4114.c55800722@nixpkgs.nixlore.dev>
In-Reply-To: <4114@nixpkgs.nixlore.dev>
References: <4114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4114#issuecomment-55800722
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also worth noting that onfailed is not triggered by reload failing.
On Sep 16, 2014 12:31 PM, "William Kennington" william@wkennington.com
wrote:

> Moving it into it's own script is the solution I came up with. Currently
> out at lunch so I'll post it soon.
> On Sep 16, 2014 12:12 PM, "lethalman" notifications@github.com wrote:
> 
> > @wkennington https://github.com/wkennington sorry I deleted the
> > message because I wrongly saw this PR as being merged.
> > 
> > Maybe OnFailure? Alternatively, move ${script} into its own script, and
> > handle its success in the reload.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/4114#issuecomment-55797464.
