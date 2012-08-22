From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix NSS library not finding root CA certificates.
Date: Wed, 22 Aug 2012 10:27:50 +0000
Message-ID: <112.c7930276@nixpkgs.nixlore.dev>
In-Reply-To: <112@nixpkgs.nixlore.dev>
References: <112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112#issuecomment-7930276
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, and I followed https://wiki.mozilla.org/NSS_Shared_DB_Howto to have
both browsers share 1 NSS db in ~/.pki
Works fine now, thanks

On Wed, Aug 22, 2012 at 12:22 PM, Shea Levy notifications@github.comwrote:

> @bluescreen303 https://github.com/bluescreen303 Ah, you've tested with
> ff? That was the one worry I had to merging this, great.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/112#issuecomment-7930166.
