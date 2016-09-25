From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kibana: 4.5.2 -> 4.6.0
Date: Sun, 25 Sep 2016 13:12:17 +0000
Message-ID: <18277.c249421202@nixpkgs.nixlore.dev>
In-Reply-To: <18277@nixpkgs.nixlore.dev>
References: <18277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18277#issuecomment-249421202
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your patience. This change actually added support for darwin and i686 (previously it would error without context), but I typo-ed the `stdenv.system` for `i686-linux`. I have fixed the typo in the key of the attrset in question instead of adding throwing, etc.
