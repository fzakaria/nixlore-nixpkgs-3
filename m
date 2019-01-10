From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsd: Don't override bind via nixpkgs.config
Date: Thu, 10 Jan 2019 09:59:59 +0000
Message-ID: <53365.r191125193@nixpkgs.nixlore.dev>
In-Reply-To: <53365@nixpkgs.nixlore.dev>
References: <53365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53365#pullrequestreview-191125193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I feel certain about merging this.  Magically overriding nixpkgs-wide bind was ugly.

I'm not even sure why `enablePython` is there, as the dnssec-* tools used here seem present even without it,  but I can't say I know the bind dnssec-* toolset that well.  Anyway, the whole override could be removed later; it seems of little consequence.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
