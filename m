From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No kodi desktop manager option
Date: Sun, 29 Mar 2015 09:33:43 +0000
Message-ID: <7057.c87378491@nixpkgs.nixlore.dev>
In-Reply-To: <7057@nixpkgs.nixlore.dev>
References: <7057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7057#issuecomment-87378491
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you said; there is a desktopManager in nixpkgs right now for both. There isn't one for kodi on any release channel though. I, at least, haven't made any deprecations yet as I think it would be prudent to keep both alongside for one major release.

For reference; the desktopManager for [kodi](https://github.com/NixOS/nixpkgs/blob/6bbec634a7799284593782a21fcba0219cdf3871/nixos/modules/services/x11/desktop-managers/kodi.nix)
