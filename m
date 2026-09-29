From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-edge,google-chrome,chromium: specify meta.cpeParts
Date: Tue, 29 Sep 2026 00:55:18 +0000
Message-ID: <568040.rc4128521412@nixpkgs.nixlore.dev>
In-Reply-To: <568040.patch.a5ae3f2fb668@nixpkgs.nixlore.dev>
References: <568040@nixpkgs.nixlore.dev> <568040.patch.a5ae3f2fb668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040#discussion_r4128521412
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260929005518.Uq3kSU_zaVZ9WcA7VBpZDphCPnlZ_6XvGYM_rouOhVY@z>

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -122,5 +122,11 @@ mkChromiumDerivation (base: rec {
>        "x86_64-linux"
>      ];
>      timeout = 172800; # 48 hours (increased from the Hydra default of 10h)
> +    identifiers.cpeParts = {

Maybe include a quick comment explaining the shared CPE to avoid any future confusion?
