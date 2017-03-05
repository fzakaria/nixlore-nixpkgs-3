From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Sun, 05 Mar 2017 19:02:19 +0000
Message-ID: <23518.c284251737@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-284251737
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus: Does work for you? After rebuilding my system with this PR, I still get the "Chromium isn't your default browser. [Set as default]" popup. I click "[Set as default]" and the message is still shown the next time I start chromium.

I restarted my machine after doing the first "nixos-rebuild boot" with this PR, and I checked / updated all nix-env packages.
