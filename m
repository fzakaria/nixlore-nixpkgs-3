From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 58.0.3029.110 -> 59.0.3071.86
Date: Thu, 15 Jun 2017 02:10:53 +0000
Message-ID: <26512.c308608539@nixpkgs.nixlore.dev>
In-Reply-To: <26512@nixpkgs.nixlore.dev>
References: <26512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26512#issuecomment-308608539
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, happens across all flavors (dev, stable, unstable) of chrome and chromium.

More info, for better repro:

* google-chrome-stable 58.0.3029.110 works just fine (from 46a2da876637f2be)
* This commit (74fd4de9567) cherry-picked on top of the latest nixos-unstable (0011f9065a) crashes
