From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kodi: use kodi fork of libdvdnav/libdvdread. Fix #24153 (dvd playback)
Date: Mon, 03 Apr 2017 07:07:38 +0000
Message-ID: <24571.c291064419@nixpkgs.nixlore.dev>
In-Reply-To: <24571@nixpkgs.nixlore.dev>
References: <24571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24571#issuecomment-291064419
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot see why travis is `failing`. My machine is on `17.03`, could that be the reason why I cannot reproduce the failure of `nix-build -A kodiPlain -A kodi -A kodiPlugins.pvr-hts`?

As for `libdvdcss` I did not use `kodi` fork, as their commits do not look like to be kodi-specific but just fixes/improvement that should be send to the upstream project. The upstream project did not want kodi "fixes" and is still actively maintained, with many commits ahead of `kodi` fork, potentially fixing same/more issues than the fork.
