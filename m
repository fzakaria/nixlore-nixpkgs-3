From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Let users install fonts to their HOME directory
Date: Mon, 28 Apr 2014 18:14:16 +0000
Message-ID: <2437.c41593309@nixpkgs.nixlore.dev>
In-Reply-To: <2437@nixpkgs.nixlore.dev>
References: <2437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2437#issuecomment-41593309
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, so, if if I have `fonts.fonts` in my `configuration.nix`, the lists do not get merged? That's weird.
Anyway I feel that having those “default” directories in the `fonts.conf` template makes more sense.
