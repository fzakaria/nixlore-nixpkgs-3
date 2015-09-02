From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make polkit optional for a minimal gui system
Date: Wed, 02 Sep 2015 15:53:43 +0000
Message-ID: <8147.c137141858@nixpkgs.nixlore.dev>
In-Reply-To: <8147@nixpkgs.nixlore.dev>
References: <8147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8147#issuecomment-137141858
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NM and systemd work without polkit. NM allows all afaict, and systemd 
only allows root.

On 09/02/2015 03:06 AM, lethalman wrote:

> @edolstra https://github.com/edolstra what services are you talking 
> about? I only see NM, in which case it will be asserted it won't work 
> without polkit.
> 
> —
> Reply to this email directly or view it on GitHub 
> https://github.com/NixOS/nixpkgs/pull/8147#issuecomment-136985640.
