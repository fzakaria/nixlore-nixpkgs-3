From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Thu, 25 Jun 2015 13:57:44 +0000
Message-ID: <8332.c115266205@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-115266205
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understood that our wpa_supplicant had no TLS-1.2 support until a few weeks ago d3e0850, so I thought re-disabling is unlikely to hurt people. There was only silence on this issue for over a week, and I really did try hard to choose a default solution likely to break the least setups (certainly not pushed _on a whim_).

So, if you truly need 1.2 (which does surprise me), we'll have to make the support a NixOS option... or do you have any better suggestion?
