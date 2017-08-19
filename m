From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 7.0.2 tabs crash
Date: Sat, 19 Aug 2017 16:08:36 +0000
Message-ID: <27759.c323532055@nixpkgs.nixlore.dev>
In-Reply-To: <27759@nixpkgs.nixlore.dev>
References: <27759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27759#issuecomment-323532055
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm It simply doesn't work out of the box. On fresh NixOS install after nix-env -iA torbrowser wil user get non-functional browser bundle. Then user needs spend time searching how to fix it. Why do we should this do every time? Why do users should do it again and again? Official bundle from tor-project doesn't work on NixOS. Tor-browsers users rely only on this nix package.
