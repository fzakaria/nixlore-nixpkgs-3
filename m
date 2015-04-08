From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Harden(ed) NixOS
Date: Wed, 08 Apr 2015 09:38:55 +0000
Message-ID: <7220.c90862817@nixpkgs.nixlore.dev>
In-Reply-To: <7220@nixpkgs.nixlore.dev>
References: <7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7220#issuecomment-90862817
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tuesday, April 07, 2015 14:10:20 Austin Seipp wrote:

> Some thoughts: Yes, I fully envision this will be controllable via a flag
> for `mkDerivation` to opt out of hardening, because there are legitimate
> cases where it's worth it.
> +1 for this. Implementing flags is a prequisite to finding out what the default 
> flag values should be and what packages are "special".
