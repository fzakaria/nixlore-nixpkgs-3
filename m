From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <nixpkgs-overlays> unusable in NixOS but still causes errors
Date: Sun, 25 Jun 2017 15:14:19 +0000
Message-ID: <24907.c310908378@nixpkgs.nixlore.dev>
In-Reply-To: <24907@nixpkgs.nixlore.dev>
References: <24907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24907#issuecomment-310908378
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got bitten by this and searched a while for a reason why my overlays don't work, although they get evaluated - luckily I found this bug report now, setting nixpkgs.overlays explicitely is fine for me, but it should really be mentioned in the [overlays docs](http://nixos.org/nixpkgs/manual/#chap-overlays). I can file a PR, if this is the route to take!
