From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 20:05:23 +0000
Message-ID: <25838.c302216319@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302216319
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything under `/run/current-system/sw/share/themes/` ? I would guess that's where it gets picked up from there though it would be strange for a package installed via user profile. Unless you have anything under `~/.themes` perhaps?
