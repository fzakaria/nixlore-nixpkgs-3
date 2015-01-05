From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Mon, 05 Jan 2015 01:13:09 +0000
Message-ID: <5246.c68658535@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-68658535
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actively working on this, currently on sal+docker and later on user
services, this will prove that sal is good enough design. I still have to
figure out how to deal with multiple identical services in one
configuration definition namespace.
On Jan 4, 2015 7:08 PM, "Tomasz Kontusz" notifications@github.com wrote:

> The most interesting effect of having SAL for me would be running
> Nix-managed services on Ubuntu. Right now I'm looking at nix-rehash, but
> this looks much more promising.
> 
> There are environments where I can't change the base OS (because of
> existing procedures, other users, or just no support from cloud provider),
> but I'd still like to use Nix for parts of it. Right now I can only use it
> for packages, but not really for services configuration.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-68642327.
