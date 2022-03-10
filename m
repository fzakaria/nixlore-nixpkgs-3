From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: init at unstable-2018-03-15
Date: Thu, 10 Mar 2022 23:52:32 +0000
Message-ID: <81200.c1064631783@nixpkgs.nixlore.dev>
In-Reply-To: <81200@nixpkgs.nixlore.dev>
References: <81200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81200#issuecomment-1064631783
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this package actually install the edid-generator script as well @flokli? That was my expectation.
It seems like it would be useful to couple this with a nixos module that can use it with the `cvt` command from `xorg.xorgserver` to generate a custom EDID from a list of modes and load it on boot. What do you all think?
