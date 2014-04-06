From: "Raahul-Kumar" <Raahul-Kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current nixos livedvd fails at stage 1 boot
Date: Sun, 06 Apr 2014 09:17:15 +0000
Message-ID: <1737.c39662872@nixpkgs.nixlore.dev>
In-Reply-To: <1737@nixpkgs.nixlore.dev>
References: <1737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1737#issuecomment-39662872
X-GitHub-Login: Raahul-Kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 4/6/14, Shea Levy notifications@github.com wrote:

> Is this still broken?
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/1737#issuecomment-39643365

Currently on new AMD hardware it is. The issue lies with the SATA
drivers. Will post in 2 weeks since I'm trying to pinpoint where it
breaks.
