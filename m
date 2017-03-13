From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add a menu launcher for the NixOS manual
Date: Mon, 13 Mar 2017 21:23:27 +0000
Message-ID: <23861.c286248247@nixpkgs.nixlore.dev>
In-Reply-To: <23861@nixpkgs.nixlore.dev>
References: <23861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23861#issuecomment-286248247
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice idea.
One thing though : the creation of the desktopItem should be conditioned on `services.xserver.enable` being `true`. Otherwise we are on a server with no desktop env at all.
