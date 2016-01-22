From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers should specify exactly what goes into resolve.conf
Date: Fri, 22 Jan 2016 17:40:12 +0000
Message-ID: <12550.c173988600@nixpkgs.nixlore.dev>
In-Reply-To: <12550@nixpkgs.nixlore.dev>
References: <12550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12550#issuecomment-173988600
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want both though. You can disable this in your dhcp client
On Fri, Jan 22, 2016 at 9:34 AM Jinjing Wang notifications@github.com
wrote:

> Current implementation appends name servers into resolveconf, this leaves
> a machine vulnerable to DNS poisoning as servers pushed from an ISP are
> also being consulted
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/12550.
