From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers input incorrectly processed when 127.0.0.1 is one of the nameservers
Date: Wed, 26 Nov 2014 02:20:42 +0000
Message-ID: <4376.c64505673@nixpkgs.nixlore.dev>
In-Reply-To: <4376@nixpkgs.nixlore.dev>
References: <4376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4376#issuecomment-64505673
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a look into this when I get home and likely merge it into #5043.
I don't know if I inadvertantly fixed it.
On Nov 25, 2014 6:18 PM, "Leon Mergen" notifications@github.com wrote:

> Any updates on this issue? If I were to try to fix this issue myself, what
> would be the best place to find out which script is overwriting resolv.conf
> ?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4376#issuecomment-64505493.
