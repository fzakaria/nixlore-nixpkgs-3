From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HOTFIX: Do not allow GRUB re-installs at the moment!
Date: Wed, 08 Jul 2015 17:50:15 +0000
Message-ID: <8710.c119676157@nixpkgs.nixlore.dev>
In-Reply-To: <8710@nixpkgs.nixlore.dev>
References: <8710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8710#issuecomment-119676157
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug should be fixed but you have to force a reinstall of grub, maybe we
need a parameter in the update file to be able to force updates when we
have fixes like this?

On Wed, Jul 8, 2015, 10:44 Eelco Dolstra notifications@github.com wrote:

> Eh, what is this for? If there is a bug, shouldn't we fix it instead?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8710#issuecomment-119674379.
