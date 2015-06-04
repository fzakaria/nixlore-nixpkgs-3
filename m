From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot messages no longer shown during boot
Date: Thu, 04 Jun 2015 12:40:47 +0000
Message-ID: <8139.c108876646@nixpkgs.nixlore.dev>
In-Reply-To: <8139@nixpkgs.nixlore.dev>
References: <8139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-108876646
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, presumably the `gfxpayload=keep` makes the kernel boot in framebuffer/non-text-mode. But since my Arch system also uses `gfxpayload=keep`, I decided to change this on the kernel side instead in PR #8173.
