From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: hostapd: extend module to allow multiple APs.
Date: Fri, 09 Aug 2019 13:38:06 +0000
Message-ID: <49171.c519922278@nixpkgs.nixlore.dev>
In-Reply-To: <49171@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171#issuecomment-519922278
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qolii this doesn't look too bad to me, but for the next two weeks, I won't have access to the hardware available to test it.

I remember @NinjaTrappeur mentioning a lot of hostapd options were still missing. Instead of adding all these, do you think it might make sense to refactor this to something like https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md describes?
