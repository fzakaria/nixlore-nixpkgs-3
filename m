From: "cdhf" <cdhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New package ghcParser
Date: Tue, 26 Aug 2014 19:55:18 +0000
Message-ID: <3791.c53479042@nixpkgs.nixlore.dev>
In-Reply-To: <3791@nixpkgs.nixlore.dev>
References: <3791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3791#issuecomment-53479042
X-GitHub-Login: cdhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 26.08.2014 12:16, Peter Simons wrote:

> This package doesn't compile: 
> http://hydra.cryp.to/build/180967/nixlog/2/raw
> 
> —
> Reply to this email directly or view it on GitHub 
> https://github.com/NixOS/nixpkgs/pull/3791#issuecomment-53400447.
> 
> I think I understand why this happens. I only have nix installed on an 
> Ubuntu machine. The auxiliary build script in the package uses 
> /bin/bash, which of course exists on my computer, but probably not on 
> hydra. Is there a recommended way to test against something like this on 
> a non NixOS computer?
