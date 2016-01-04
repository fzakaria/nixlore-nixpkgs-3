From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Add gssapi patch used by other major distros
Date: Mon, 04 Jan 2016 15:20:52 +0000
Message-ID: <12079.c168704236@nixpkgs.nixlore.dev>
In-Reply-To: <12079@nixpkgs.nixlore.dev>
References: <12079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12079#issuecomment-168704236
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean: customised `default.nix` but with two lines in `all-packages.nix`.
One with `patch = true` and another is  `patch = false`.
On 4 Jan 2016 17:24, "Vladimír Čunát" notifications@github.com wrote:

> In my opinion that should be a separate package.
> 
> What exactly do you mean by that? IMO it's best to customize this
> expression to optionally apply this patch, if both options make sense to
> people.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/12079#issuecomment-168689951.
