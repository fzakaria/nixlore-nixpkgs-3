From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Sat, 25 Mar 2017 12:21:05 +0000
Message-ID: <23518.c289208433@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-289208433
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Something went wrong then, because setting chromium as default browser should make `chromium-browser.desktop` the default app reported by `xdg-*`.

You need to set this chromium as the default browser before it can report being the default one. Chromium has never recognised chromium.desktop as itself.
