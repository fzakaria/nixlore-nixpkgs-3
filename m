From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 16:19:58 +0000
Message-ID: <543034.rc4506895507@nixpkgs.nixlore.dev>
In-Reply-To: <543034.patch.73f2eaa6585f@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.patch.73f2eaa6585f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4506895507
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108161958.Glh1ePvwp_lqFrb7rohqWeQt_zSLmNAJDMew-Ujfl_8@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -571,6 +571,8 @@
>  
>  - `services.nar-serve.domain` now applies. The option was declared, but the service never got it, thus it did nothing. With it set, nar-serve serves each store path under its own sub-domain.
>  
> +- `isponsorblocktv` now has a module (`services.isponsorblocktv`), which adds a dedicated user and group, and systemd services for the main program, and its setup script `isponsorblocktv-setup`, which needs to be run manually. See [upstream usage doc](https://github.com/dmunozv04/iSponsorBlockTV#usage)

Wrong section. Here is is under "Other notable changes" but it should be under "New modules" https://github.com/gaelj/nixpkgs/blob/b918200aa37f4b9547bdb26c38a756c634146d52/nixos/doc/manual/release-notes/rl-2611.section.md#new-modules-sec-release-2611-new-modules
