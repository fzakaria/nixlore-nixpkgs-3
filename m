From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Fri, 21 Jul 2023 06:19:26 +0000
Message-ID: <86601.c1645041154@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-1645041154
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Your snippet from https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-757959059 was still required for me to have emoji support in KDE (despite having Noto Color Emoji in place beforehand).

Can we reconsider to have it as part of the `fonts` module (disabled by default)? - It would've saved me many hours of digging. And judging by the Discourse [thread](https://discourse.nixos.org/t/kde-doesnt-render-nerd-font-glyphs/30153/5) I'm not alone.
