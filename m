From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iproute2's buildFlags do not reference the derivation
Date: Wed, 08 Mar 2017 13:36:20 +0000
Message-ID: <23625.c285041835@nixpkgs.nixlore.dev>
In-Reply-To: <23625@nixpkgs.nixlore.dev>
References: <23625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23625#issuecomment-285041835
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't where the configuration is located opaque to the user anyway?

Not really, the user is free to put whatever they want into /etc wherever it doesn't interfere with nixos's generated config. It's not "The NixOS Way" but it will work.
